##### Automated File Backup

A Bash script that identifies files modified within the previous 24 hours, creates a compressed backup archive of these files and moves it to a specified destination directory.


### Requirements

Linux or WSL

Bash


### Usage

Make the script executable:

"chmod u+x backup.sh"

Run the script:

"bash.sh important-documents ."


### Output

A compressed .tar.gz backup archive named using the current Unix timestamp.


### Acknowledgements

Based on the final project from IBM's Linux Commands and Shell Scripting course.
