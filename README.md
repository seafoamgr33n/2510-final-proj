# HAlberd Technologies Faculty Account Tool: Usage Manual
## Team Awesome Sauce: Reed Smith, Masha Kochan, Ethan Weller, Devin Bain CSC 2510 DevOps Final Project

This tool creates Ubuntu accounts for TNTech Computer Science faculty. It reads names from the department website, lets you add one user by hand, and asks for a license key before it runs.

 ## Before You Start
+ Ubuntu 26.04
+ Bash 5.3.9
+ curl 8.18.0 (the version included with Ubuntu 26.04)
+ git, to download the code
+ Internet access and sudo rights
+ The 16-digit license key from the Scrum master's email

## Get the Code

Install git if it is not already installed:

`sudo apt install git`

Clone the repository and move into its folder:

`git clone https://github.com/seafoamgr33n/2510-final-proj.git
cd 2510-final-proj`

Check your versions with these commands:

`bash --version`
`curl --version`

The first line of each result shows the version number.

## Setup

Open a terminal in the project folder and run:

`chmod +x *.sh`

Run the Program

`sudo ./main.sh`

On the first run, the program asks for the license key. Type the 16 digits and press Enter. You only enter the key once.

## Menu

Choose an option from the menu.
1. Migrate users: download the faculty page, read the names, and create an account for each person. If a user already exists, their password will be regenerated.
2. Add user: type a first name and a last name, and the program creates one account.
3. Exit
   
## Usernames and Passwords
Accounts use the same format every time. For example, Jane Doe gets:

+ Username: jane.doe
+ Password: Base64 (excluded /,+,=) length 12. 
## Success Check
Go to switch user in Ubuntu or log out.

If the account exists, the system shows its user ID.
## Common Problems
+ Permission denied: run chmod +x *.sh.
+ Run as root: start the program with sudo.
+ Invalid license key: enter the key from the email again.
+ Migrate option runs but does nothing/No names found: It is possible that there was an issue reaching the faculty page, attempt the migration again and check results. Otherwise, check the internet connection of the device. Curl must have access to pull faculty names.

# Halberd Technologies Faculty Account Tool: User Manual

**Team Awesome Sauce:** Reed Smith, Masha Kochan, Ethan Weller, Devin Bain  
**Course:** CSC 2510 DevOps Final Project

---

## What This Tool Does

The tool creates Ubuntu accounts for Tennessee Tech Computer Science faculty and staff.

It offers two options:
- **Migrate Users:** Downloads faculty and staff names from the department website and automatically creates accounts.
- **Add a User:** Creates an individual account using a first and last name.

The program checks system requirements and verifies a license key before running.

## Requirements

| Requirement | Minimum |
|---|---|
| Operating System | Ubuntu 26.04 or newer |
| Bash | 5.3.9 or newer |
| curl | 8.18.0 |
| git | Required |
| Internet | Required |
| sudo permissions | Required |
| License key | 16-digit key from Scrum master |

*The tool may run on other systems, but compatibility is not guaranteed.*

## Installation and Setup

**1. Open a terminal** using `Ctrl + Alt + T`.

**2. Check your versions:**

```bash
bash --version
curl --version
```

Install missing software if needed:

```bash
sudo apt install curl git
```

**3. Download the project:**

```bash
git clone https://github.com/seafoamgr33n/2510-final-proj.git
cd 2510-final-proj
```

**4. Make the scripts executable:**

```bash
chmod +x *.sh
```

**5. Start the program:**

```bash
sudo ./main.sh
```

The program automatically checks your Ubuntu and Bash versions. Warnings indicate that your system may not meet the requirements.

## License Activation

The first time you run the program, enter the 16-digit license key provided by the Scrum master.

- Correct key: `License activated.`
- Incorrect key: `Invalid license key.`

The license is saved on the computer, so you only need to enter it once. Nothing will appear on screen while typing the key.

## Using the Main Menu

After activation, the following menu appears:

```text
Main Menu
1. Migrate Users  2. Add User  3. Exit
Selection:
```

**Option 1: Migrate Users**
1. Enter `1`.
2. The program downloads the faculty webpage and extracts names.
3. An account is created for each person found.

An internet connection is required.

**Option 2: Add User**
1. Enter `2`.
2. Enter the person's first name.
3. Enter their last name.
4. The account is created.

Enter each name as one word without spaces.

**Option 3: Exit**

Enter `3` to close the program.

> **Warning:** An empty menu selection runs Option 1 (Migrate Users).

## Usernames and Passwords

Usernames follow this format:

```text
firstname.lastname
```

Each account receives a randomly generated 12-digit numerical password.

Usernames and passwords are saved in `userpassoutput.txt` in the project folder.

To view them:

```bash
sudo cat userpassoutput.txt
```

**Security Warning:** Passwords are stored in plain text. Keep this file private and securely delete or store it after distributing the passwords.

## Verifying and Removing Accounts

To check whether an account exists:

```bash
id jane.doe
```

If successful, Ubuntu displays the user's ID. Otherwise, it reports that the user does not exist.

To view all system usernames:

```bash
cut -d: -f1 /etc/passwd
```

To remove an account:

```bash
sudo userdel jane.doe
```

Replace `jane.doe` with the appropriate username.

## Project Files

| File | Purpose |
|---|---|
| `main.sh` | Runs system checks, license verification, and the main menu. |
| `licensing.sh` | Handles license activation. |
| `find_faculty.sh` | Downloads the faculty webpage and extracts names. |
| `parse.sh` | Processes names and creates accounts. |
| `makeuser.sh` | Creates accounts and generates passwords. |
| `add_user.sh` | Alternate single-user script used by automated tests. |
| `userpassoutput.txt` | Stores generated usernames and passwords. |
| `/etc/halberd_license.dat` | Stores license information. |
| `raw.txt` | Temporary downloaded webpage data. |
| `parsed_faculty_staff.txt` | Temporary list of extracted names. |

The temporary files are automatically deleted after migration.

## Common Problems

| Problem | Solution |
|---|---|
| `Permission denied` | Run `chmod +x *.sh`. |
| `Run as root.` | Start with `sudo ./main.sh`. |
| `Invalid license key.` | Check the 16-digit key. |
| `No such file or directory` | Make sure you're inside `2510-final-proj`. |
| No names found | Check your internet connection. |
| `Curl could not be found!` | Run `sudo apt install curl`. |
| Ubuntu version warning | Use Ubuntu 26.04 or newer. |
| User already exists | The account has already been created. |
| Can't find a password | Check `userpassoutput.txt`. |

## Quick Reference

To download and start the program:

```bash
git clone https://github.com/seafoamgr33n/2510-final-proj.git
cd 2510-final-proj
chmod +x *.sh
sudo ./main.sh
```

Enter your license key when prompted, then select **1** to migrate faculty accounts, **2** to add an individual user, or **3** to exit.
