# Display the user manual of any command
man [command name]

# Display details about machine hostname
hostnamectl
lsb_release -a

# Display Linux distro version
cat /etc/*-release

# Get kernel-release
uname -r

# Whereis - locate the binary, source, and manual page files for a command

# Shows only the first executable file that will be run
which python3

# Shows all python3 files in $PATH
which -a python3

# Shows the binary file and the location of the man documentation
whereis python3

# Show bash history
history

# Search Bash shell command history
history | grep "stuff"

# List all environment variables
printenv
printenv | grep -E -w 'HOME|PWD|USER'

# Command that allows you to execute a command periodically (Ctrl+C to stop watching)
watch ls
watch date
watch -n 1 free -m

# Searches for the text "search_string" inside the file sample.txt
cat sample.txt | grep search_string
# The better way:
grep "search_string" sample.txt

# Perform a case-insensitive search for the word in file
grep -i 'string' output.log
# or read all files under each directory
grep -r 'string' .

grep -rnw '/path/to/somewhere/' -e 'pattern'
# -r or -R is recursive,
# -n is line number, and
# -w stands for match the whole word.
# -l (lower-case L) can be added to just give the file name of matching files.
# -e is the pattern used during the search

# Along with these, --exclude, --include, --exclude-dir flags could be used for efficient searching:
# This will only search through those files which have .c or .h extensions:
grep --include=\*.{c,h} -rnw '/path/to/somewhere/' -e "pattern"
#This will exclude searching all the files ending with .o extension:
grep --exclude=\*.o -rnw '/path/to/somewhere/' -e "pattern"
# For directories it's possible to exclude one or more directories using the --exclude-dir parameter. For example, this will exclude the dirs dir1/, dir2/ and all of them matching *.dst/:
grep --exclude-dir={dir1,dir2,*.dst} -rnw '/path/to/search/' -e "pattern"

# Find a file
# find starting/path e.g. /var/www/ expression e.g. -name "*.html"
find . -name tnsnames.ora

# Find all files in current and subfolders based on wildcard matching
find . -name "*.sh"

# Used to list types of all the files
file *

# Compress an entire directory
tar -czvf file.tar.gz /path/to/dir

# Extracting tar.gz file
tar -xvf archive.tar.gz

# Run a Linux Command in the Background
# Here the output of the ping command is redirected to the output.log file. You can replace it with /dev/null if you want to discard the result.
# The 2>&1 tells Bash to redirect any errors to the same file. The final & signals Bash to run this command in the background.
ping -c5 8.8.8.8 >output.log 2>&1 &

# Use the jobs utility to display the status of all stopped and background jobs in the current shell session:
jobs -l

# To terminate the background process, use the kill command followed by the process ID:
kill -9 25177

# Nohup, short for no hang up is a command in Linux systems that keep processes running even after exiting the shell or terminal.
nohup --version
nohup ping -c5 8.8.8.8 >output.log 2>&1 &

# Retrieve last 100 lines logs
tail -100 output.log

# To find the Process ID (PID) of a process run by nohup using the output.log
lsof output.log

# Read commands from string
bash -c 'date && cal'

# Symlink for directory
ln -s /home/user/documents/project_files /home/user/my_project

# Copying files from one folder to another on the same computer.
rsync -avP ~/Documents/ /media/external_drive/Backup/
# -a: Archive mode (keep permissions/dates).
# -v: Verbose (show me files).
# -P: Show progress bar.

# Sending files from your computer to a server. You need SSH access to the server.
rsync -avzP ~/WebProject/ user@192.168.1.50:/var/www/html/
# -z: Compresses data (faster over the internet).

# Downloading files from a server to your computer.
rsync -avzP user@192.168.1.50:/var/www/html/ ~/LocalBackup/

# Delete files in destination that are not in source (mirror)
rsync -av --delete source/ destination/

Before running a complex rsync (especially using --delete), before doing anything risky, ask rsync to pretend:.
rsync -av --delete --dry-run source/ destination/

# Copy only specific files, exclude others
rsync -avP --include="*.jpg" --include="*.png" --exclude="*" /source/ /dest/

# Downloading file in background
wget -b <file>

# Copy all from Local Location to Remote Location (Upload)
scp -r /path/from/local username@hostname:/path/to/remote
# To copy all from Remote Location to Local Location (Download)
scp -r username@hostname:/path/from/remote /path/to/local
# Custom Port where xxxx is custom port number
scp -r -P xxxx username@hostname:/path/from/remote /path/to/local
# Copy on current directory from Remote to Local
scp -r username@hostname:/path/from/remote .

# Help:
#-r Recursively copy all directories and files
# Always use full location from /, Get full location/path by pwd
# scp will replace all existing files
# hostname will be hostname or IP address
# if custom port is needed (besides port 22) use -P PortNumber
# . - it means current working directory

# Netcat (nc) is used for establishing connections, listening on ports, 
# and reading/writing raw data across network connections over TCP and UDP.

# # Check whether TCP port 80 is open, similar to ping:
nc -zvn google.com 80
nc -zv google.com 80 443

# Listen for incoming TCP connections
nc -lv 12345

# Listen for incoming UDP packets
nc -luv 12345

# Send a message to a remote host
echo "Hello from Netcat" | nc 192.168.1.100 12345

# Options:
# -l        Listen for an incoming connection instead of initiating one.
# -z        Zero-I/O mode: scan for listening services without sending data.
# -v        Verbose mode: print detailed connection information.
# -n        Numeric-only: skip DNS resolution (expect raw IP addresses).
# -u        Use UDP instead of the default TCP.
# -w <sec>  Set a timeout (in seconds) for connections and idle reads.
# -k        Keep listening for new connections after a client disconnects (requires -l).
# -N        Close the network socket after EOF on stdin (OpenBSD netcat).
# -p <port> Specify the local source port for outgoing connections (cannot be combined with -l in OpenBSD nc).

# Checking local IP address
hostname -I
ip addr show
ifconfig

# Checking public IP address
curl ifconfig.me

# In order to get a list of all TCP and UDP network services up-and-running by default in linux
ss -tulpn

# bc (Basic Calculator)
# bc Command Options:
# -l	--mathlib	Defines a library of math functions and sets the scale variable to 20. The default scale value is 0.
# -i	--interactive	Forces the interactive mode.
# -q	--quiet	Starts the command without printing the GNU bc welcome.
# -v	--version	Prints the program version number, copyright, and quits.

echo "12 + 5" | bc
echo "scale=2; 10 / 3" | bc
echo "scale=6; 10 / 3" | bc
echo "scale=4; s(1)" | bc -l
echo "5.5 > 5.4" | bc
echo "i=1; while(i<=3) { i; i+=1 }" | bc

bc <<<"236-192"
bc <<<"1+1"

# Basic loop with dates
dates=("1789-07-14" "1815-06-18" "1903-12-17" "1945-05-08" "1969-07-20" "1989-11-09" "2001-09-11" "2008-08-08" "2015-10-21")

for date in "${dates[@]}"; do
    echo "Iteration: $date"
done

# Basic loop with sleep
iterations=100

counter=1
while true; do
    echo "Loop iteration $counter"
    # Your commands here

	# Pause for 10 minutes (600 seconds)
    sleep 600

    counter=$((counter + 1))

    if [ $counter -gt $iterations ]; then
        echo "Loop finished after $iterations iterations."
        break
    fi
done

## Steps to write and execute a script
# Open the terminal. Go to the directory where you want to create your script.
cd ~
cd work

# Create a empty file with .sh extension.
touch hello_world.sh

# The first line should tell the shell which interpreter to use.
#!/bin/bash
echo "Hello, world!"

# Make it executable
chmod +x hello_world.sh

# Run the script
./hello_world.sh

# Define the source and destination directories
source_dir="/path/to/source"
destination_dir="/path/to/destination"
# Copy the files from the source directory to the destination directory
cp -R $source_dir $destination_dir
# Log the results of the backup
echo "Backup complete. $(date)" >> /var/log/backup.log

# Assign values to shell variables
varName='someValue'
echo $varName
# or
echo "$varName"
# or
echo "${varName}"
# Deleting variables
unset variablename
# To set value of an environment variable
export Variable="value"
# Displaying an environment variable value
echo $Variable
# Displays all environment variables
env
