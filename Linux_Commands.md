# Linux Administration Commands

This document contains the commands required for Task 2 of the o2h DevOps Fresher Assessment.

---

### 1. Display Current User
Displays the username of the user currently logged into the terminal.
```bash
whoami
```

### 2. Show Disk Usage
Displays the amount of disk space available and used on mounted filesystems. The `-h` flag makes the output human-readable (in GB, MB, etc.).
```bash
df -h
```

### 3. Show Memory Usage
Displays the total amount of free and used physical memory (RAM) and swap memory in the system. The `-m` flag displays the values in megabytes.
```bash
free -m
```

### 4. Find All `.log` Files
Searches recursively starting from the current directory (`.`) for any files matching the extension `.log`.
```bash
find . -name "*.log"
```

### 5. Create a Backup Folder
Creates a new directory named `backup` in the current working directory.
```bash
mkdir backup
```

### 6. Compress a Directory
Creates a compressed archive (`.tar.gz`) of a folder (e.g., `project/`).
- `-c`: Create a new archive
- `-z`: Compress the archive using gzip
- `-v`: Verbosely list files processed
- `-f`: Use archive file
```bash
tar -czvf backup.tar.gz project/
```
