using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text.RegularExpressions;

namespace bankmgmt
{
    public sealed class BankResult
    {
        public bool Ok { get; private set; }
        public string Message { get; private set; }

        public static BankResult Success(string message)
        {
            return new BankResult { Ok = true, Message = message };
        }

        public static BankResult Fail(string message)
        {
            return new BankResult { Ok = false, Message = message };
        }
    }

    public sealed class CustomerRecord
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Address { get; set; }
        public string Phone { get; set; }
        public string Adhar { get; set; }
        public string Status { get; set; }
    }

    public sealed class CustomerHome
    {
        public string Name { get; set; }
        public string Holder { get; set; }
        public string AccountNo { get; set; }
        public string AccountType { get; set; }
        public string Status { get; set; }
        public string OpenDate { get; set; }
        public string Balance { get; set; }
        public string Deposits { get; set; }
        public string Withdrawals { get; set; }
        public string Transactions { get; set; }
    }

    public sealed class AdminHome
    {
        public int Customers { get; set; }
        public int Accounts { get; set; }
        public string Deposits { get; set; }
        public string Withdrawals { get; set; }
    }

    public static class BankData
    {
        private static readonly object Gate = new object();
        private static bool ready;

        public static void EnsureReady()
        {
            if (ready)
            {
                return;
            }

            lock (Gate)
            {
                if (ready)
                {
                    return;
                }

                using (var con = Open())
                {
                    WidenPassword(con, "tbl_admin");
                    WidenPassword(con, "tbl_user_login");
                    EnsureLoanTable(con);
                    MigratePasswords(con, "tbl_admin", "adminid");
                    MigratePasswords(con, "tbl_user_login", "loginid");
                }

                ready = true;
            }
        }

        public static BankResult CustomerLogin(string username, string password, out int customerId, out int loginRowId, out string storedUsername)
        {
            customerId = 0;
            loginRowId = 0;
            storedUsername = null;
            EnsureReady();

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrEmpty(password))
            {
                return BankResult.Fail("Invalid username or password");
            }

            using (var con = Open())
            using (var cmd = new SqlCommand(@"SELECT loginid, id, username, password
                                              FROM tbl_user_login
                                              WHERE username=@username", con))
            {
                cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username.Trim();
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        bool upgrade;
                        if (!PasswordHasher.Verify(password, Convert.ToString(reader["password"]), out upgrade))
                        {
                            continue;
                        }

                        customerId = Convert.ToInt32(reader["id"]);
                        loginRowId = Convert.ToInt32(reader["loginid"]);
                        storedUsername = Convert.ToString(reader["username"]);
                        break;
                    }
                }
            }

            if (loginRowId == 0)
            {
                return BankResult.Fail("Invalid username or password");
            }

            if (!CustomerExists(customerId))
            {
                return BankResult.Fail("Invalid username or password");
            }

            if (!IsActive(customerId))
            {
                return BankResult.Fail("This account is inactive. Please contact the branch.");
            }

            UpgradeLoginPassword(loginRowId, password);
            return BankResult.Success(null);
        }

        public static BankResult AdminLogin(string username, string password, out int adminId, out string storedUsername)
        {
            adminId = 0;
            storedUsername = null;
            EnsureReady();

            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrEmpty(password))
            {
                return BankResult.Fail("Invalid username or password");
            }

            using (var con = Open())
            using (var cmd = new SqlCommand(@"SELECT adminid, username, password
                                              FROM tbl_admin
                                              WHERE username=@username", con))
            {
                cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username.Trim();
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        if (!PasswordHasher.Verify(password, Convert.ToString(reader["password"])))
                        {
                            continue;
                        }

                        adminId = Convert.ToInt32(reader["adminid"]);
                        storedUsername = Convert.ToString(reader["username"]);
                        break;
                    }
                }
            }

            if (adminId == 0)
            {
                return BankResult.Fail("Invalid username or password");
            }

            UpgradeAdminPassword(adminId, password);
            return BankResult.Success(null);
        }

        public static DataTable CustomerGrid()
        {
            EnsureReady();
            DataTable table = Query(@"SELECT id, name, address, phone, adhar
                                      FROM tbl_user
                                      ORDER BY id");
            foreach (DataRow row in table.Rows)
            {
                row["adhar"] = MaskAdhar(Convert.ToString(row["adhar"]));
            }

            return table;
        }

        public static CustomerRecord FindCustomer(int id)
        {
            EnsureReady();
            using (var con = Open())
            using (var cmd = new SqlCommand(@"SELECT id, name, address, phone, adhar
                                              FROM tbl_user WHERE id=@id", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                using (var reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return null;
                    }

                    return new CustomerRecord
                    {
                        Id = Convert.ToInt32(reader["id"]),
                        Name = Convert.ToString(reader["name"]),
                        Address = Convert.ToString(reader["address"]),
                        Phone = Convert.ToString(reader["phone"]),
                        Adhar = Convert.ToString(reader["adhar"]),
                        Status = IsActive(Convert.ToInt32(reader["id"])) ? "Active" : "Inactive"
                    };
                }
            }
        }

        public static CustomerHome LoadCustomerHome(int customerId)
        {
            CustomerRecord customer = FindCustomer(customerId);
            var home = new CustomerHome
            {
                Name = customer == null ? "Customer" : customer.Name,
                Holder = customer == null ? "Customer Name" : customer.Name,
                Status = customer == null ? "Not Available" : customer.Status,
                AccountNo = "Not opened",
                AccountType = "Not Available",
                OpenDate = "Not Available",
                Balance = Money(0),
                Deposits = Money(0),
                Withdrawals = Money(0),
                Transactions = "0"
            };

            if (customer == null)
            {
                return home;
            }

            DataTable accounts = Accounts(customerId);
            if (accounts.Rows.Count > 0)
            {
                DataRow primary = accounts.Rows[0];
                home.AccountNo = Convert.ToString(primary["accno"]);
                home.AccountType = Convert.ToString(primary["acc_type"]);
                home.OpenDate = Convert.ToString(primary["open_date"]);
                home.Balance = Money(primary["balance"]);
            }

            using (var con = Open())
            {
                home.Deposits = Money(Scalar(con, null, @"SELECT ISNULL(SUM(d.d_amount),0)
                    FROM tbl_deposit d INNER JOIN tbl_account a ON a.accno=d.accno WHERE a.id=@id", customerId));
                home.Withdrawals = Money(Scalar(con, null, @"SELECT ISNULL(SUM(w.w_amount),0)
                    FROM tbl_withdraw w INNER JOIN tbl_account a ON a.accno=w.w_accno WHERE a.id=@id", customerId));
                int count = Convert.ToInt32(Scalar(con, null, @"SELECT
                    (SELECT COUNT(*) FROM tbl_deposit d INNER JOIN tbl_account a ON a.accno=d.accno WHERE a.id=@id) +
                    (SELECT COUNT(*) FROM tbl_withdraw w INNER JOIN tbl_account a ON a.accno=w.w_accno WHERE a.id=@id)", customerId));
                home.Transactions = count.ToString(CultureInfo.InvariantCulture);
            }

            return home;
        }

        public static AdminHome LoadAdminHome()
        {
            EnsureReady();
            using (var con = Open())
            {
                return new AdminHome
                {
                    Customers = Convert.ToInt32(Scalar(con, null, "SELECT COUNT(*) FROM tbl_user", null)),
                    Accounts = Convert.ToInt32(Scalar(con, null, "SELECT COUNT(*) FROM tbl_account", null)),
                    Deposits = Money(Scalar(con, null, "SELECT ISNULL(SUM(d_amount),0) FROM tbl_deposit", null)),
                    Withdrawals = Money(Scalar(con, null, "SELECT ISNULL(SUM(w_amount),0) FROM tbl_withdraw", null))
                };
            }
        }

        public static DataTable Accounts(int? customerId)
        {
            EnsureReady();
            string sql = @"SELECT a.accno, a.acc_type, a.balance, a.open_date, a.id, u.name,
                CASE WHEN EXISTS (
                    SELECT 1 FROM tbl_inactive i
                    WHERE i.id=a.id
                      AND i.inactive_id=(SELECT MAX(inactive_id) FROM tbl_inactive WHERE id=a.id)
                      AND LOWER(i.status)='inactive')
                THEN 'Inactive' ELSE 'Active' END AS status
                FROM tbl_account a
                INNER JOIN tbl_user u ON u.id=a.id";
            if (customerId.HasValue)
            {
                sql += " WHERE a.id=@id";
            }

            sql += " ORDER BY a.accno";
            return Query(sql, customerId);
        }

        public static DataTable Customers()
        {
            EnsureReady();
            return Query("SELECT id, name FROM tbl_user ORDER BY name, id");
        }

        public static DataTable Deposits(int? customerId)
        {
            EnsureReady();
            string sql = @"SELECT d.d_date, d.accno, d.d_amount, u.name
                           FROM tbl_deposit d
                           INNER JOIN tbl_account a ON a.accno=d.accno
                           INNER JOIN tbl_user u ON u.id=a.id";
            if (customerId.HasValue)
            {
                sql += " WHERE a.id=@id";
            }

            sql += " ORDER BY d.did DESC";
            return Query(sql, customerId);
        }

        public static DataTable Withdrawals(int? customerId)
        {
            EnsureReady();
            string sql = @"SELECT w.w_date AS d_date, w.w_accno AS accno, w.w_amount AS d_amount, u.name
                           FROM tbl_withdraw w
                           INNER JOIN tbl_account a ON a.accno=w.w_accno
                           INNER JOIN tbl_user u ON u.id=a.id";
            if (customerId.HasValue)
            {
                sql += " WHERE a.id=@id";
            }

            sql += " ORDER BY w.wid DESC";
            return Query(sql, customerId);
        }

        public static DataTable Transactions(int? customerId)
        {
            EnsureReady();
            string filter = customerId.HasValue ? " WHERE a.id=@id" : string.Empty;
            string sql = @"SELECT txn_date, txn_type, accno, amount, name FROM (
                    SELECT d.d_date AS txn_date, 'Deposit' AS txn_type, d.accno AS accno,
                           d.d_amount AS amount, u.name AS name, d.did AS seq
                    FROM tbl_deposit d
                    INNER JOIN tbl_account a ON a.accno=d.accno
                    INNER JOIN tbl_user u ON u.id=a.id" + filter + @"
                    UNION ALL
                    SELECT w.w_date, 'Withdrawal', w.w_accno, w.w_amount, u.name, w.wid
                    FROM tbl_withdraw w
                    INNER JOIN tbl_account a ON a.accno=w.w_accno
                    INNER JOIN tbl_user u ON u.id=a.id" + filter + @"
                ) t
                ORDER BY COALESCE(TRY_CONVERT(date, txn_date, 105), CONVERT(date, '19000101', 112)) DESC, seq DESC";
            return Query(sql, customerId);
        }

        public static DataTable Loans()
        {
            EnsureReady();
            return Query(@"SELECT l.loan_id, u.name, l.loan_type, l.amount, l.tenure_months, l.status, l.applied_on
                           FROM tbl_loan l
                           INNER JOIN tbl_user u ON u.id=l.id
                           ORDER BY l.loan_id DESC");
        }

        public static BankResult CreateCustomer(string name, string address, string phone, string adhar)
        {
            EnsureReady();
            string error;
            if (!ValidateProfile(name, address, phone, adhar, out error))
            {
                return BankResult.Fail(error);
            }

            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int id = InsertCustomer(con, tx, name.Trim(), address.Trim(), phone.Trim(), adhar.Trim());
                InsertAccount(con, tx, id, "Savings", 0);
                tx.Commit();
            }

            return BankResult.Success("Data inserted successfully!");
        }

        public static BankResult UpdateCustomer(int id, string name, string address, string phone, string adhar)
        {
            EnsureReady();
            string error;
            if (!ValidateProfile(name, address, phone, adhar, out error))
            {
                return BankResult.Fail(error);
            }

            using (var con = Open())
            using (var cmd = new SqlCommand(@"UPDATE tbl_user
                                              SET name=@name, address=@address, phone=@phone, adhar=@adhar
                                              WHERE id=@id", con))
            {
                AddProfile(cmd, name.Trim(), address.Trim(), phone.Trim(), adhar.Trim());
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                int affected = cmd.ExecuteNonQuery();
                if (affected == 0)
                {
                    return BankResult.Fail("Customer was not found.");
                }
            }

            return BankResult.Success("Data updated successfully!");
        }

        public static BankResult DeleteCustomer(int id)
        {
            EnsureReady();
            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                Execute(con, tx, "DELETE FROM tbl_deposit WHERE accno IN (SELECT accno FROM tbl_account WHERE id=@id)", id);
                Execute(con, tx, "DELETE FROM tbl_withdraw WHERE w_accno IN (SELECT accno FROM tbl_account WHERE id=@id)", id);
                Execute(con, tx, "DELETE FROM tbl_loan WHERE id=@id", id);
                Execute(con, tx, "DELETE FROM tbl_account WHERE id=@id", id);
                Execute(con, tx, "DELETE FROM tbl_user_login WHERE id=@id", id);
                Execute(con, tx, "DELETE FROM tbl_inactive WHERE id=@id", id);
                int affected = Execute(con, tx, "DELETE FROM tbl_user WHERE id=@id", id);
                tx.Commit();
                if (affected == 0)
                {
                    return BankResult.Fail("The customer to delete could not be found.");
                }
            }

            return BankResult.Success("Data deleted successfully!");
        }

        public static BankResult OpenAccount(string name, string address, string phone, string adhar, string username, string password, string confirm, string accountType, out int accountNo)
        {
            accountNo = 0;
            EnsureReady();
            string error;
            if (!ValidateProfile(name, address, phone, adhar, out error) ||
                !ValidateUsername(username, out error) ||
                !ValidatePassword(password, confirm, username, out error))
            {
                return BankResult.Fail(error);
            }

            string type = NormalizeType(accountType);
            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                if (UsernameTaken(con, tx, username.Trim()))
                {
                    return BankResult.Fail("That username is already in use.");
                }

                int id = InsertCustomer(con, tx, name.Trim(), address.Trim(), phone.Trim(), adhar.Trim());
                accountNo = InsertAccount(con, tx, id, type, 0);
                InsertLogin(con, tx, id, username.Trim(), password);
                tx.Commit();
            }

            return BankResult.Success("Your account " + accountNo.ToString(CultureInfo.InvariantCulture) + " is open. Sign in with username " + username.Trim() + ".");
        }

        public static BankResult OpenAdditionalAccount(int customerId, string accountType, int openingBalance)
        {
            EnsureReady();
            if (FindCustomer(customerId) == null)
            {
                return BankResult.Fail("Select a customer.");
            }

            if (openingBalance < 0 || openingBalance > 10000000)
            {
                return BankResult.Fail("Opening balance must be between 0 and 10000000.");
            }

            string type = NormalizeType(accountType);
            int accno;
            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                accno = InsertAccount(con, tx, customerId, type, openingBalance);
                if (openingBalance > 0)
                {
                    InsertDepositRow(con, tx, accno, openingBalance);
                }

                tx.Commit();
            }

            return BankResult.Success("Account " + accno.ToString(CultureInfo.InvariantCulture) + " opened.");
        }

        public static BankResult CreateLogin(int customerId, string username, string password, string confirm)
        {
            EnsureReady();
            string error;
            if (FindCustomer(customerId) == null)
            {
                return BankResult.Fail("Select a customer.");
            }

            if (!ValidateUsername(username, out error) || !ValidatePassword(password, confirm, username, out error))
            {
                return BankResult.Fail(error);
            }

            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                if (UsernameTaken(con, tx, username.Trim()))
                {
                    return BankResult.Fail("That username is already in use.");
                }

                InsertLogin(con, tx, customerId, username.Trim(), password);
                tx.Commit();
            }

            return BankResult.Success("Login created for " + username.Trim() + ".");
        }

        public static BankResult SetStatus(int customerId, bool active)
        {
            EnsureReady();
            if (FindCustomer(customerId) == null)
            {
                return BankResult.Fail("Select a customer.");
            }

            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int inactiveId = NextId(con, tx, "tbl_inactive", "inactive_id");
                using (var cmd = new SqlCommand(@"INSERT INTO tbl_inactive (inactive_id, status, id)
                                                  VALUES (@inactive_id, @status, @id)", con, tx))
                {
                    cmd.Parameters.Add("@inactive_id", SqlDbType.Int).Value = inactiveId;
                    cmd.Parameters.Add("@status", SqlDbType.NVarChar, 100).Value = active ? "Active" : "Inactive";
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                    cmd.ExecuteNonQuery();
                }

                tx.Commit();
            }

            return BankResult.Success(active ? "Customer activated." : "Customer marked inactive.");
        }

        public static BankResult Deposit(int accno, int amount, int? ownerId)
        {
            return MoveMoney(accno, amount, ownerId, true);
        }

        public static BankResult Withdraw(int accno, int amount, int? ownerId)
        {
            return MoveMoney(accno, amount, ownerId, false);
        }

        public static BankResult Transfer(int fromAcc, int toAcc, int amount, int ownerId)
        {
            EnsureReady();
            if (fromAcc == toAcc)
            {
                return BankResult.Fail("Choose two different accounts.");
            }

            string amountError;
            if (!ValidateAmount(amount, out amountError))
            {
                return BankResult.Fail(amountError);
            }

            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int fromOwner;
                int fromBalance;
                if (!TryLockAccount(con, tx, fromAcc, out fromOwner, out fromBalance))
                {
                    return BankResult.Fail("The source account was not found.");
                }

                if (fromOwner != ownerId)
                {
                    return BankResult.Fail("You can transfer only from your own account.");
                }

                int toOwner;
                int toBalance;
                if (!TryLockAccount(con, tx, toAcc, out toOwner, out toBalance))
                {
                    return BankResult.Fail("The destination account was not found.");
                }

                if (!IsActive(fromOwner) || !IsActive(toOwner))
                {
                    return BankResult.Fail("One of these accounts is inactive.");
                }

                if (fromBalance < amount)
                {
                    return BankResult.Fail("Insufficient balance.");
                }

                SetBalance(con, tx, fromAcc, fromBalance - amount);
                SetBalance(con, tx, toAcc, toBalance + amount);
                InsertWithdrawRow(con, tx, fromAcc, amount);
                InsertDepositRow(con, tx, toAcc, amount);
                tx.Commit();
            }

            return BankResult.Success("Transfer completed.");
        }

        public static BankResult ChangeCustomerPassword(int customerId, int loginRowId, string currentPassword, string newPassword, string confirm)
        {
            EnsureReady();
            string error;
            if (!ValidatePassword(newPassword, confirm, null, out error))
            {
                return BankResult.Fail(error);
            }

            using (var con = Open())
            {
                int rowId = loginRowId;
                string stored = null;
                if (rowId > 0)
                {
                    using (var cmd = new SqlCommand("SELECT password FROM tbl_user_login WHERE loginid=@loginid AND id=@id", con))
                    {
                        cmd.Parameters.Add("@loginid", SqlDbType.Int).Value = rowId;
                        cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                        object value = cmd.ExecuteScalar();
                        stored = value == null ? null : Convert.ToString(value);
                    }
                }

                if (stored == null)
                {
                    using (var cmd = new SqlCommand("SELECT loginid, password FROM tbl_user_login WHERE id=@id", con))
                    {
                        cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                        using (var reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                if (PasswordHasher.Verify(currentPassword, Convert.ToString(reader["password"])))
                                {
                                    rowId = Convert.ToInt32(reader["loginid"]);
                                    stored = Convert.ToString(reader["password"]);
                                    break;
                                }
                            }
                        }
                    }
                }

                if (stored == null || !PasswordHasher.Verify(currentPassword, stored))
                {
                    return BankResult.Fail("Current password is incorrect.");
                }

                using (var update = new SqlCommand("UPDATE tbl_user_login SET password=@password WHERE loginid=@loginid", con))
                {
                    update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(newPassword);
                    update.Parameters.Add("@loginid", SqlDbType.Int).Value = rowId;
                    update.ExecuteNonQuery();
                }
            }

            return BankResult.Success("Password changed.");
        }

        public static BankResult ChangeAdminPassword(int adminId, string currentPassword, string newPassword, string confirm)
        {
            EnsureReady();
            string error;
            if (!ValidatePassword(newPassword, confirm, null, out error))
            {
                return BankResult.Fail(error);
            }

            using (var con = Open())
            {
                string stored;
                using (var cmd = new SqlCommand("SELECT password FROM tbl_admin WHERE adminid=@id", con))
                {
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = adminId;
                    object value = cmd.ExecuteScalar();
                    if (value == null)
                    {
                        return BankResult.Fail("Administrator was not found.");
                    }

                    stored = Convert.ToString(value);
                }

                if (!PasswordHasher.Verify(currentPassword, stored))
                {
                    return BankResult.Fail("Current password is incorrect.");
                }

                using (var update = new SqlCommand("UPDATE tbl_admin SET password=@password WHERE adminid=@id", con))
                {
                    update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(newPassword);
                    update.Parameters.Add("@id", SqlDbType.Int).Value = adminId;
                    update.ExecuteNonQuery();
                }
            }

            return BankResult.Success("Password changed.");
        }

        public static BankResult ResetPassword(string username, string phone, string newPassword, string confirm)
        {
            EnsureReady();
            string error;
            if (string.IsNullOrWhiteSpace(username) || string.IsNullOrWhiteSpace(phone))
            {
                return BankResult.Fail("Those details did not match our records.");
            }

            if (!ValidatePassword(newPassword, confirm, username, out error))
            {
                return BankResult.Fail(error);
            }

            var rows = new List<int>();
            using (var con = Open())
            using (var cmd = new SqlCommand(@"SELECT l.loginid
                                              FROM tbl_user_login l
                                              INNER JOIN tbl_user u ON u.id=l.id
                                              WHERE l.username=@username AND u.phone=@phone", con))
            {
                cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username.Trim();
                cmd.Parameters.Add("@phone", SqlDbType.NVarChar, 100).Value = phone.Trim();
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        rows.Add(Convert.ToInt32(reader["loginid"]));
                    }
                }

                if (rows.Count == 0)
                {
                    return BankResult.Fail("Those details did not match our records.");
                }

                foreach (int rowId in rows)
                {
                    using (var update = new SqlCommand("UPDATE tbl_user_login SET password=@password WHERE loginid=@loginid", con))
                    {
                        update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(newPassword);
                        update.Parameters.Add("@loginid", SqlDbType.Int).Value = rowId;
                        update.ExecuteNonQuery();
                    }
                }
            }

            return BankResult.Success("Password updated. You can sign in now.");
        }

        public static BankResult ApplyLoan(int customerId, string loanType, int amount, int tenureMonths)
        {
            EnsureReady();
            if (FindCustomer(customerId) == null)
            {
                return BankResult.Fail("Please sign in again.");
            }

            if (!IsActive(customerId))
            {
                return BankResult.Fail("Inactive customers cannot apply.");
            }

            if (amount < 1000 || amount > 10000000)
            {
                return BankResult.Fail("Amount must be between 1000 and 10000000.");
            }

            if (tenureMonths < 6 || tenureMonths > 360)
            {
                return BankResult.Fail("Tenure must be between 6 and 360 months.");
            }

            string type = loanType == "Education" ? "Education" : "Home";
            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int loanId = NextId(con, tx, "tbl_loan", "loan_id");
                using (var cmd = new SqlCommand(@"INSERT INTO tbl_loan
                    (loan_id, id, loan_type, amount, tenure_months, status, applied_on)
                    VALUES (@loan_id, @id, @loan_type, @amount, @tenure, 'Pending', @applied_on)", con, tx))
                {
                    cmd.Parameters.Add("@loan_id", SqlDbType.Int).Value = loanId;
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                    cmd.Parameters.Add("@loan_type", SqlDbType.NVarChar, 50).Value = type;
                    cmd.Parameters.Add("@amount", SqlDbType.Int).Value = amount;
                    cmd.Parameters.Add("@tenure", SqlDbType.Int).Value = tenureMonths;
                    cmd.Parameters.Add("@applied_on", SqlDbType.NVarChar, 20).Value = Today();
                    cmd.ExecuteNonQuery();
                }

                tx.Commit();
            }

            return BankResult.Success("Application submitted. A branch officer will review it.");
        }

        public static BankResult DecideLoan(int loanId, bool approve)
        {
            EnsureReady();
            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int customerId;
                int amount;
                using (var cmd = new SqlCommand(@"SELECT id, amount FROM tbl_loan WITH (UPDLOCK, HOLDLOCK)
                                                  WHERE loan_id=@loan_id AND status='Pending'", con, tx))
                {
                    cmd.Parameters.Add("@loan_id", SqlDbType.Int).Value = loanId;
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            return BankResult.Fail("That application is no longer pending.");
                        }

                        customerId = Convert.ToInt32(reader["id"]);
                        amount = Convert.ToInt32(reader["amount"]);
                    }
                }

                if (approve)
                {
                    if (!IsActive(customerId))
                    {
                        return BankResult.Fail("The customer is inactive.");
                    }

                    object acc = Scalar(con, tx, "SELECT TOP 1 accno FROM tbl_account WITH (UPDLOCK, HOLDLOCK) WHERE id=@id ORDER BY accno", customerId);
                    if (acc == null || acc == DBNull.Value)
                    {
                        return BankResult.Fail("Open an account before approving this loan.");
                    }

                    int accno = Convert.ToInt32(acc);
                    int owner;
                    int balance;
                    if (!TryLockAccount(con, tx, accno, out owner, out balance))
                    {
                        return BankResult.Fail("The customer account was not found.");
                    }

                    if (balance > int.MaxValue - amount)
                    {
                        return BankResult.Fail("The account cannot hold this amount.");
                    }

                    SetBalance(con, tx, accno, balance + amount);
                    InsertDepositRow(con, tx, accno, amount);
                }

                using (var update = new SqlCommand("UPDATE tbl_loan SET status=@status WHERE loan_id=@loan_id AND status='Pending'", con, tx))
                {
                    update.Parameters.Add("@status", SqlDbType.NVarChar, 30).Value = approve ? "Approved" : "Rejected";
                    update.Parameters.Add("@loan_id", SqlDbType.Int).Value = loanId;
                    update.ExecuteNonQuery();
                }

                tx.Commit();
            }

            return BankResult.Success(approve ? "Loan approved and credited to the customer's first account." : "Loan rejected.");
        }

        public static string MaskAdhar(string adhar)
        {
            if (string.IsNullOrEmpty(adhar) || adhar.Length < 4)
            {
                return "Not Available";
            }

            if (adhar.Length == 12)
            {
                return "XXXX XXXX " + adhar.Substring(8, 4);
            }

            return new string('X', adhar.Length - 4) + adhar.Substring(adhar.Length - 4);
        }

        public static string Money(object value)
        {
            decimal amount = 0;
            if (value != null && value != DBNull.Value)
            {
                amount = Convert.ToDecimal(value, CultureInfo.InvariantCulture);
            }

            return amount.ToString("N2", CultureInfo.InvariantCulture);
        }

        private static BankResult MoveMoney(int accno, int amount, int? ownerId, bool deposit)
        {
            EnsureReady();
            string amountError;
            if (!ValidateAmount(amount, out amountError))
            {
                return BankResult.Fail(amountError);
            }

            using (var con = Open())
            using (var tx = con.BeginTransaction())
            {
                int owner;
                int balance;
                if (!TryLockAccount(con, tx, accno, out owner, out balance))
                {
                    return BankResult.Fail("Account was not found.");
                }

                if (ownerId.HasValue && owner != ownerId.Value)
                {
                    return BankResult.Fail("That account does not belong to you.");
                }

                if (!IsActive(owner))
                {
                    return BankResult.Fail("This customer is inactive.");
                }

                if (!deposit && balance < amount)
                {
                    return BankResult.Fail("Insufficient balance.");
                }

                if (deposit && balance > int.MaxValue - amount)
                {
                    return BankResult.Fail("The account cannot hold this amount.");
                }

                SetBalance(con, tx, accno, deposit ? balance + amount : balance - amount);
                if (deposit)
                {
                    InsertDepositRow(con, tx, accno, amount);
                }
                else
                {
                    InsertWithdrawRow(con, tx, accno, amount);
                }

                tx.Commit();
            }

            return BankResult.Success(deposit ? "Deposit completed." : "Withdrawal completed.");
        }

        private static bool TryLockAccount(SqlConnection con, SqlTransaction tx, int accno, out int owner, out int balance)
        {
            owner = 0;
            balance = 0;
            using (var cmd = new SqlCommand(@"SELECT id, balance FROM tbl_account WITH (UPDLOCK, ROWLOCK)
                                              WHERE accno=@accno", con, tx))
            {
                cmd.Parameters.Add("@accno", SqlDbType.Int).Value = accno;
                using (var reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return false;
                    }

                    owner = Convert.ToInt32(reader["id"]);
                    balance = Convert.ToInt32(reader["balance"]);
                    return true;
                }
            }
        }

        private static void SetBalance(SqlConnection con, SqlTransaction tx, int accno, int balance)
        {
            using (var cmd = new SqlCommand("UPDATE tbl_account SET balance=@balance WHERE accno=@accno", con, tx))
            {
                cmd.Parameters.Add("@balance", SqlDbType.Int).Value = balance;
                cmd.Parameters.Add("@accno", SqlDbType.Int).Value = accno;
                cmd.ExecuteNonQuery();
            }
        }

        private static void InsertDepositRow(SqlConnection con, SqlTransaction tx, int accno, int amount)
        {
            int did = NextId(con, tx, "tbl_deposit", "did");
            using (var cmd = new SqlCommand(@"INSERT INTO tbl_deposit (did, accno, d_amount, d_date)
                                              VALUES (@did, @accno, @amount, @d_date)", con, tx))
            {
                cmd.Parameters.Add("@did", SqlDbType.Int).Value = did;
                cmd.Parameters.Add("@accno", SqlDbType.Int).Value = accno;
                cmd.Parameters.Add("@amount", SqlDbType.Int).Value = amount;
                cmd.Parameters.Add("@d_date", SqlDbType.NVarChar, 100).Value = Today();
                cmd.ExecuteNonQuery();
            }
        }

        private static void InsertWithdrawRow(SqlConnection con, SqlTransaction tx, int accno, int amount)
        {
            int wid = NextId(con, tx, "tbl_withdraw", "wid");
            using (var cmd = new SqlCommand(@"INSERT INTO tbl_withdraw (wid, w_accno, w_amount, w_date)
                                              VALUES (@wid, @accno, @amount, @w_date)", con, tx))
            {
                cmd.Parameters.Add("@wid", SqlDbType.Int).Value = wid;
                cmd.Parameters.Add("@accno", SqlDbType.Int).Value = accno;
                cmd.Parameters.Add("@amount", SqlDbType.Int).Value = amount;
                cmd.Parameters.Add("@w_date", SqlDbType.NVarChar, 100).Value = Today();
                cmd.ExecuteNonQuery();
            }
        }

        private static int InsertCustomer(SqlConnection con, SqlTransaction tx, string name, string address, string phone, string adhar)
        {
            using (var cmd = new SqlCommand(@"INSERT INTO tbl_user (name, address, phone, adhar)
                                              OUTPUT INSERTED.id
                                              VALUES (@name, @address, @phone, @adhar)", con, tx))
            {
                AddProfile(cmd, name, address, phone, adhar);
                return Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        private static int InsertAccount(SqlConnection con, SqlTransaction tx, int customerId, string accountType, int balance)
        {
            int accno = NextId(con, tx, "tbl_account", "accno");
            using (var cmd = new SqlCommand(@"INSERT INTO tbl_account (accno, acc_type, balance, open_date, id)
                                              VALUES (@accno, @acc_type, @balance, @open_date, @id)", con, tx))
            {
                cmd.Parameters.Add("@accno", SqlDbType.Int).Value = accno;
                cmd.Parameters.Add("@acc_type", SqlDbType.VarChar, 50).Value = accountType;
                cmd.Parameters.Add("@balance", SqlDbType.Int).Value = balance;
                cmd.Parameters.Add("@open_date", SqlDbType.NVarChar, 100).Value = Today();
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                cmd.ExecuteNonQuery();
            }

            return accno;
        }

        private static void InsertLogin(SqlConnection con, SqlTransaction tx, int customerId, string username, string password)
        {
            using (var cmd = new SqlCommand(@"INSERT INTO tbl_user_login (username, password, id)
                                              VALUES (@username, @password, @id)", con, tx))
            {
                cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username;
                cmd.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(password);
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                cmd.ExecuteNonQuery();
            }
        }

        private static bool UsernameTaken(SqlConnection con, SqlTransaction tx, string username)
        {
            using (var cmd = new SqlCommand("SELECT COUNT(*) FROM tbl_user_login WITH (UPDLOCK, HOLDLOCK) WHERE username=@username", con, tx))
            {
                cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username;
                return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
            }
        }

        private static bool CustomerExists(int id)
        {
            using (var con = Open())
            {
                object value = Scalar(con, null, "SELECT COUNT(*) FROM tbl_user WHERE id=@id", id);
                return Convert.ToInt32(value) > 0;
            }
        }

        private static bool IsActive(int customerId)
        {
            using (var con = Open())
            using (var cmd = new SqlCommand(@"SELECT TOP 1 status FROM tbl_inactive
                                              WHERE id=@id ORDER BY inactive_id DESC", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId;
                object value = cmd.ExecuteScalar();
                if (value == null || value == DBNull.Value)
                {
                    return true;
                }

                return !string.Equals(Convert.ToString(value), "Inactive", StringComparison.OrdinalIgnoreCase);
            }
        }

        private static void UpgradeLoginPassword(int loginRowId, string password)
        {
            using (var con = Open())
            using (var cmd = new SqlCommand("SELECT password FROM tbl_user_login WHERE loginid=@id", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = loginRowId;
                string stored = Convert.ToString(cmd.ExecuteScalar());
                bool upgrade;
                if (!PasswordHasher.Verify(password, stored, out upgrade) || !upgrade)
                {
                    return;
                }
            }

            using (var con = Open())
            using (var update = new SqlCommand("UPDATE tbl_user_login SET password=@password WHERE loginid=@id", con))
            {
                update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(password);
                update.Parameters.Add("@id", SqlDbType.Int).Value = loginRowId;
                update.ExecuteNonQuery();
            }
        }

        private static void UpgradeAdminPassword(int adminId, string password)
        {
            using (var con = Open())
            using (var cmd = new SqlCommand("SELECT password FROM tbl_admin WHERE adminid=@id", con))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = adminId;
                string stored = Convert.ToString(cmd.ExecuteScalar());
                bool upgrade;
                if (!PasswordHasher.Verify(password, stored, out upgrade) || !upgrade)
                {
                    return;
                }
            }

            using (var con = Open())
            using (var update = new SqlCommand("UPDATE tbl_admin SET password=@password WHERE adminid=@id", con))
            {
                update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = PasswordHasher.Hash(password);
                update.Parameters.Add("@id", SqlDbType.Int).Value = adminId;
                update.ExecuteNonQuery();
            }
        }

        private static bool ValidateProfile(string name, string address, string phone, string adhar, out string error)
        {
            if (string.IsNullOrWhiteSpace(name) || name.Trim().Length > 100)
            {
                error = "Enter the customer name.";
                return false;
            }

            if (string.IsNullOrWhiteSpace(address) || address.Trim().Length > 100)
            {
                error = "Enter the address.";
                return false;
            }

            if (!Regex.IsMatch(phone ?? string.Empty, @"^[0-9]{10}$"))
            {
                error = "Enter a 10 digit phone number.";
                return false;
            }

            if (!Regex.IsMatch(adhar ?? string.Empty, @"^[0-9]{12}$"))
            {
                error = "Enter a valid 12 digit Aadhaar number.";
                return false;
            }

            error = null;
            return true;
        }

        private static bool ValidateUsername(string username, out string error)
        {
            if (!Regex.IsMatch(username ?? string.Empty, @"^[A-Za-z0-9._]{3,30}$"))
            {
                error = "Username must be 3 to 30 letters, numbers, dots, or underscores.";
                return false;
            }

            error = null;
            return true;
        }

        private static bool ValidatePassword(string password, string confirm, string username, out string error)
        {
            if (string.IsNullOrEmpty(password) || password.Length < 6 || password.Length > 100)
            {
                error = "Password must be 6 to 100 characters.";
                return false;
            }

            if (!string.Equals(password, confirm, StringComparison.Ordinal))
            {
                error = "Passwords do not match.";
                return false;
            }

            if (!string.IsNullOrEmpty(username) && string.Equals(password, username.Trim(), StringComparison.OrdinalIgnoreCase))
            {
                error = "Password must be different from the username.";
                return false;
            }

            error = null;
            return true;
        }

        private static bool ValidateAmount(int amount, out string error)
        {
            if (amount <= 0 || amount > 10000000)
            {
                error = "Enter an amount between 1 and 10000000.";
                return false;
            }

            error = null;
            return true;
        }

        private static string NormalizeType(string accountType)
        {
            return string.Equals(accountType, "Current", StringComparison.OrdinalIgnoreCase) ? "Current" : "Savings";
        }

        private static string Today()
        {
            return DateTime.Now.ToString("dd-MM-yyyy", CultureInfo.InvariantCulture);
        }

        private static void AddProfile(SqlCommand cmd, string name, string address, string phone, string adhar)
        {
            cmd.Parameters.Add("@name", SqlDbType.NVarChar, 100).Value = name;
            cmd.Parameters.Add("@address", SqlDbType.NVarChar, 100).Value = address;
            cmd.Parameters.Add("@phone", SqlDbType.NVarChar, 100).Value = phone;
            cmd.Parameters.Add("@adhar", SqlDbType.NVarChar, 100).Value = adhar;
        }

        private static int NextId(SqlConnection con, SqlTransaction tx, string table, string column)
        {
            string sql = "SELECT ISNULL(MAX(" + Bracket(column) + "),0)+1 FROM " + Bracket(table) + " WITH (UPDLOCK, HOLDLOCK)";
            return Convert.ToInt32(Scalar(con, tx, sql, null));
        }

        private static string Bracket(string identifier)
        {
            return "[" + identifier.Replace("]", "]]") + "]";
        }

        private static int Execute(SqlConnection con, SqlTransaction tx, string sql, int id)
        {
            using (var cmd = new SqlCommand(sql, con, tx))
            {
                cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                return cmd.ExecuteNonQuery();
            }
        }

        private static object Scalar(SqlConnection con, SqlTransaction tx, string sql, object id)
        {
            using (var cmd = tx == null ? new SqlCommand(sql, con) : new SqlCommand(sql, con, tx))
            {
                if (id != null)
                {
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = id;
                }

                return cmd.ExecuteScalar();
            }
        }

        private static DataTable Query(string sql, int? customerId = null)
        {
            using (var con = Open())
            using (var cmd = new SqlCommand(sql, con))
            {
                if (customerId.HasValue)
                {
                    cmd.Parameters.Add("@id", SqlDbType.Int).Value = customerId.Value;
                }

                using (var adapter = new SqlDataAdapter(cmd))
                {
                    var table = new DataTable();
                    adapter.Fill(table);
                    return table;
                }
            }
        }

        private static void WidenPassword(SqlConnection con, string table)
        {
            using (var cmd = new SqlCommand(@"
                IF EXISTS (
                    SELECT 1
                    FROM sys.columns c
                    INNER JOIN sys.tables t ON t.object_id=c.object_id
                    WHERE t.name=@table AND c.name='password' AND c.max_length < 512)
                BEGIN
                    DECLARE @sql nvarchar(300) = N'ALTER TABLE ' + QUOTENAME(@table) + N' ALTER COLUMN password nvarchar(256) NOT NULL';
                    EXEC sp_executesql @sql;
                END", con))
            {
                cmd.Parameters.Add("@table", SqlDbType.NVarChar, 128).Value = table;
                cmd.ExecuteNonQuery();
            }
        }

        private static void EnsureLoanTable(SqlConnection con)
        {
            using (var cmd = new SqlCommand(@"
                IF OBJECT_ID('dbo.tbl_loan', 'U') IS NULL
                BEGIN
                    CREATE TABLE dbo.tbl_loan (
                        loan_id int NOT NULL CONSTRAINT PK_tbl_loan PRIMARY KEY,
                        id int NOT NULL,
                        loan_type nvarchar(50) NOT NULL,
                        amount int NOT NULL,
                        tenure_months int NOT NULL,
                        status nvarchar(30) NOT NULL,
                        applied_on nvarchar(20) NOT NULL
                    );
                END", con))
            {
                cmd.ExecuteNonQuery();
            }
        }

        private static void MigratePasswords(SqlConnection con, string table, string keyColumn)
        {
            var pending = new List<KeyValuePair<int, string>>();
            using (var cmd = new SqlCommand("SELECT " + Bracket(keyColumn) + " AS keyid, password FROM " + Bracket(table), con))
            using (var reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    string password = Convert.ToString(reader["password"]);
                    if (!password.StartsWith("pbkdf2:", StringComparison.Ordinal))
                    {
                        pending.Add(new KeyValuePair<int, string>(Convert.ToInt32(reader["keyid"]), PasswordHasher.Hash(password)));
                    }
                }
            }

            foreach (var item in pending)
            {
                using (var update = new SqlCommand("UPDATE " + Bracket(table) + " SET password=@password WHERE " + Bracket(keyColumn) + "=@id", con))
                {
                    update.Parameters.Add("@password", SqlDbType.NVarChar, 256).Value = item.Value;
                    update.Parameters.Add("@id", SqlDbType.Int).Value = item.Key;
                    update.ExecuteNonQuery();
                }
            }
        }

        private static SqlConnection Open()
        {
            var connection = new SqlConnection(ConfigurationManager.ConnectionStrings["BankingConnection"].ConnectionString);
            connection.Open();
            return connection;
        }
    }
}
