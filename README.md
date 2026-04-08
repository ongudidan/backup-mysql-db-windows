### 📌 Fix: Bypass Foreign Key Errors During SQL Import (MySQL / MariaDB)

If an SQL import fails with foreign key errors (e.g. `#1824 Failed to open the referenced table`):

1. Open the `.sql` file in a text editor.
2. Add this line at the **very top** of the file:

   ```sql
   SET FOREIGN_KEY_CHECKS=0;
   ```
3. Add this line at the **very bottom** of the file:

   ```sql
   SET FOREIGN_KEY_CHECKS=1;
   ```
4. Save the file and re-import it.

**Note:** This temporarily disables foreign key checks during import.
Ensure all referenced tables exist after import; re-add constraints if needed.

---

### 📅 Automate with Windows Task Scheduler (Every 30 Mins)

1. **Open Task Scheduler**:
   - Press `Win + R`, type `taskschd.msc`, and hit Enter.

2. **Create Task**:
   - Click **Create Task...** in the Actions panel.
   - Name the task (e.g., "Database Backup").

3. **Configure Trigger**:
   - Go to the **Triggers** tab and click **New...**.
   - Set to **One time**.
   - Under **Advanced settings**, check **Repeat task every** and select `30 minutes`.
   - Set **for a duration of** to `Indefinitely`.
   - Click **OK**.

4. **Configure Action**:
   - Go to the **Actions** tab and click **New...**.
   - **Action**: `Start a program`.
   - **Program/script**: `wscript.exe`
   - **Add arguments**: `"C:\DB_Backups\backup_pos_hidden.vbs"`
   - Click **OK**.

5. Click **OK** to finish.
# backup-mysql-db-windows
