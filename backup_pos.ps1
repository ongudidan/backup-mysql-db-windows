# -----------------------------
# POS Backup Script (PowerShell)
# Single run (for scheduler)
# -----------------------------

# Paths
$BackupPath = "C:\DB_Backups"
$MySQLPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe"

# Database credentials
$DBUser = "root"
$DBPass = ""
$DBName = "delta_pos"

# Ensure backup folder exists
if (-Not (Test-Path $BackupPath)) {
    New-Item -ItemType Directory -Path $BackupPath | Out-Null
}

# Timestamp for unique filename
$timestamp = Get-Date -Format "yyyy-MM-dd_HHmmss"

# Backup file
$BackupFile = Join-Path $BackupPath "$DBName`_$timestamp.sql"

# Run the backup
& "$MySQLPath" -u $DBUser $DBName > $BackupFile 2>> (Join-Path $BackupPath "backup_error.log")

# Optional: log success if run manually
if ($Host.Name -eq "ConsoleHost") {
    Write-Host "✅ Backup completed: $BackupFile"
}

# -----------------------------
# Keep only the latest 144 backups
# -----------------------------
$MaxFiles = 144
$Backups = Get-ChildItem $BackupPath -Filter "*.sql" | Sort-Object LastWriteTime -Descending

if ($Backups.Count -gt $MaxFiles) {
    $Backups[$MaxFiles..($Backups.Count-1)] | ForEach-Object {
        try {
            Remove-Item $_.FullName -Force
        } catch {
            # Ignore errors if file is locked
        }
    }
}
