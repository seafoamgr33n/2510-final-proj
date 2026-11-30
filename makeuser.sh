#!/bin/bash
# pull in user and password in a loop
FIRST="$1" # first input
LAST="$2"

#create a USER
USER="$FIRST.$LAST"

#create a PASS - OLD
# PASS="${FIRST}${LAST}HALBERD"

# randomly generate a list of 12 numbers.
# Shuf was only creating len 10, brute-forcable
# Line gets base64 rand and removes (/,+,=)
PASS="$(openssl rand -base64 24 | tr -dc 'a-z-A-Z0-9' | head -c 12)"

echo "Creating user with user $USER and randomly generated password output to userpassoutput.txt "
echo "USERNAME: $USER PASSWORD: $PASS" >> userpassoutput.txt

#create a user account
#ideally add -m for a home directory for the user and defaults 
#but im not doing that
if ( id "$USER" > /dev/null 2>&1 ); then
	echo "$USER already exists, regenerating password."
else
	useradd "$USER"
fi

#set the password bc useradd needs an encrypted (not plaintext) pass
echo "$USER:$PASS" | chpasswd
