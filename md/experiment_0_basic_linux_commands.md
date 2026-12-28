# Exp 00 · Basic Linux Commands (CLI Primer)

**Status:** Published · **Module Outcome:** Prerequisite Warmup (CO1) · **Duration:** Practice / Bridge Session

> **Lab Safety Rule:** Practice **only** inside your own home directory (`~`) or a temporary practice folder such as `~/eh-practice`. **Never** run `rm -rf` on system folders like `/`, `/etc`, or `/home`, and avoid using `sudo` unless a lab step specifically asks for it.

---

## Part A: Pre-Lab Tutorial & Warmup

Linux is controlled mostly through the **Terminal** (also called the **CLI** or Command-Line Interface). Instead of clicking folders, you type short commands to move around, create files, and inspect text.

### Core Concepts

| Concept | Simple Meaning | Example |
| :--- | :--- | :--- |
| **Terminal / Shell** | The window where you type commands | `bash` |
| **Home Directory (`~`)** | Your personal folder inside Linux | `/home/student` |
| **Root Directory (`/`)** | The top-level folder that holds everything | `/` |
| **Absolute Path** | Full path starting from `/` | `/home/student/eh-practice` |
| **Relative Path** | Path starting from where you currently are | `eh-practice/notes.txt` |
| **Flag / Option** | Extra letter(s) that change how a command behaves | `-l`, `-a`, `-r`, `-p` |

### Quick Command Cheat Sheet (with Useful Variants)

| Task | Base Command | Common Variants | What It Does |
| :--- | :--- | :--- | :--- |
| **Where am I?** | `pwd` | — | Prints your current working directory |
| **List files** | `ls` | `ls -l`, `ls -a`, `ls -la`, `ls -lh` | `-l` = details, `-a` = hidden files, `-h` = human-readable sizes |
| **Change folder** | `cd <dir>` | `cd ..`, `cd ~`, `cd -`, `cd /` | `..` = up one level, `~` = home, `-` = previous folder |
| **Create folder** | `mkdir <dir>` | `mkdir -p a/b/c` | `-p` creates parent folders automatically |
| **Create empty file** | `touch <file>` | `touch a.txt b.txt` | Creates one or more blank files |
| **View file text** | `cat <file>` | `head -n 5`, `tail -n 5`, `less` | Prints whole file, top lines, bottom lines, or paged view |
| **Copy** | `cp <src> <dst>` | `cp -r <dir1> <dir2>` | `-r` copies a folder and everything inside it |
| **Move / Rename** | `mv <old> <new>` | `mv file.txt folder/` | Renames a file or moves it into a folder |
| **Delete** | `rm <file>` | `rm -i`, `rm -r`, `rmdir` | `-i` asks before deleting, `-r` deletes folders, `rmdir` deletes empty folders |
| **Clear screen** | `clear` | `Ctrl + L` | Cleans up the terminal window |
| **Get help** | `man <cmd>` | `<cmd> --help` | Opens the manual page (press `q` to quit) |

> **Remember:** Linux is **case-sensitive**. `Notes.txt`, `notes.txt`, and `NOTES.TXT` are three different files.

### Warm-Up Practice Tasks (Safe, Inside Your Home Folder)

Run these commands one by one before starting the Lab Manual Record:

1. Run `pwd` and write down the full path of your current folder.
2. Run `ls -la ~`. Notice the hidden files whose names start with a dot (`.`).
3. Run `cd /etc` and then `ls | head -n 5` to peek at five system configuration entries.
4. Run `cd -` to jump straight back to your previous folder, then `cd ~` to make sure you are home.
5. Check the help screen for `ls` by running `ls --help | head -n 10`.
6. Use the **Up Arrow** key to recall your last command, and press `Tab` while typing a folder name to test auto-complete.

<details>
<summary>Quick self-check answers</summary>

1. **What is the difference between `ls` and `ls -la`?** `ls` shows normal file names; `ls -la` shows **all** files (including hidden dot-files) in **long** format with permissions, owner, size, and date.
2. **Which command creates `lab/exp0/logs` in one step even if `lab` does not exist?** `mkdir -p lab/exp0/logs`.
3. **Why is `rm -ri` safer than `rm -rf` for beginners?** `-i` asks for confirmation before deleting each file, while `-f` forces deletion with no warning.

</details>

---

## Part B: Lab Manual Record

*Write these five sections in your lab manual using **your own** username and terminal outputs.*

### 1. Experiment Title

**Experiment 0:** Basic Linux File System Navigation and File Management Commands

### 2. Aim

To practice navigating the Linux file system and creating, viewing, copying, moving, renaming, and safely removing files and directories using core CLI commands (`pwd`, `ls`, `cd`, `mkdir`, `touch`, `cat`, `cp`, `mv`, `rm`) and their common options.

### 3. Procedure

**Step 1: Confirm your starting directory and inspect it**

```bash
pwd
ls
ls -la
```

**Step 2: Create a practice folder structure using `mkdir -p`**

```bash
mkdir -p ~/eh-practice/notes ~/eh-practice/backups
cd ~/eh-practice
pwd
ls -lh
```

**Step 3: Create and populate files**

```bash
touch readme.txt temp.txt .hidden.txt
echo "Ethical Hacking Lab - Basic Linux Practice" > readme.txt
echo "Line 2: Practicing CLI commands" >> readme.txt
cat readme.txt
ls -a
```

*(Note: `>` creates/overwrites a file; `>>` appends a new line to the end.)*

**Step 4: Copy and move/rename files**

```bash
cp readme.txt backups/readme_backup.txt
mv temp.txt notes/
mv notes/temp.txt notes/renamed.txt
ls -R
```

*(`ls -R` lists files recursively inside all subfolders.)*

**Step 5: Navigate with relative paths and inspect backups**

```bash
cd notes
pwd
cd ..
cd backups
cat readme_backup.txt
cd ~/eh-practice
```

**Step 6: Copy a whole directory, then safely remove files and folders**

```bash
cp -r notes notes_copy
rm -i notes/renamed.txt
rmdir notes
rm -r notes_copy
ls -la
```

*(When `rm -i` asks `remove regular empty file 'notes/renamed.txt'?`, type `y` and press Enter.)*

**Step 7: Clean up (Optional — leave `eh-practice` if you want to keep it for review)**

```bash
cd ~
rm -rf ~/eh-practice
ls ~
```

#### Quick Troubleshooting

| Problem | Likely Fix |
| :--- | :--- |
| `No such file or directory` | Run `pwd` and `ls` to check your current folder and exact spelling/case. |
| `rm: cannot remove 'dir': Is a directory` | Use `rmdir` for an empty folder or `rm -r` for a non-empty folder. |
| `rmdir: failed to remove 'dir': Directory not empty` | Delete or move the files inside it first, or use `rm -r`. |
| Stuck inside `man` or `less` | Press the **`q`** key on your keyboard to quit. |

### 4. Sample Input & Expected Outputs

| Step | Input Command | Expected Output (Summary) |
| :--- | :--- | :--- |
| 1 | `pwd` | `/home/student` |
| 2 | `mkdir -p ~/eh-practice/notes ~/eh-practice/backups` then `ls -lh` | Shows `backups` and `notes` directories |
| 3 | `cat readme.txt` and `ls -a` | Displays the two written lines; `ls -a` includes `.hidden.txt` |
| 4 | `ls -R` | Lists `readme.txt`, `backups/readme_backup.txt`, and `notes/renamed.txt` |
| 5 | `cat readme_backup.txt` | Same two lines as `readme.txt` |
| 6 | `rm -i notes/renamed.txt` → `rmdir notes` → `rm -r notes_copy` | Prompts for confirmation, then removes `notes` and `notes_copy` |

#### Sample Terminal Output

**Steps 2 & 3:**

```text
$ pwd
/home/student/eh-practice

$ cat readme.txt
Ethical Hacking Lab - Basic Linux Practice
Line 2: Practicing CLI commands

$ ls -a
.  ..  backups  .hidden.txt  notes  readme.txt  temp.txt
```

**Steps 4 & 6:**

```text
$ ls -R
.:
backups  notes  readme.txt

./backups:
readme_backup.txt

./notes:
renamed.txt

$ rm -i notes/renamed.txt
rm: remove regular empty file 'notes/renamed.txt'? y
```

> **Important:** Write your **actual** username, path, and terminal outputs in your lab manual—do not copy the sample text blindly.

### 5. Result

**Model Result:**
Basic Linux file system navigation and file management commands (`pwd`, `ls`, `cd`, `mkdir`, `touch`, `cat`, `cp`, `mv`, and `rm`) were successfully practiced inside `~/eh-practice`. Directories were created with `mkdir -p`, files were written and viewed with `echo`/`cat`, hidden files were verified using `ls -a`, and files/folders were copied, renamed, and safely removed using `cp -r`, `mv`, `rm -i`, `rmdir`, and `rm -r`.

**Student Checklist (Include in Your Result):**

- [ ] Pass/Fail status for navigation (`pwd`, `cd`), directory creation (`mkdir -p`), file ops (`touch`, `cat`, `cp`, `mv`), and deletion (`rm -i`, `rmdir`, `rm -r`)
- [ ] Your actual home directory path from `pwd`
- [ ] Confirmation that you observed a hidden file using `ls -a`
- [ ] Any error encountered and how you fixed it