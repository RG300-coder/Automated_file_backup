#! /usr/bin/env bash


######################################################################
######## Back up files modified within the previous 24 hours ########
######################################################################


#### Download and extract the example files

# wget "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBM-LX0117EN-SkillsNetwork/labs/Final%20Project/important-documents.zip"
# unzip important-documents.zip

### Test the script 

# touch important-documents/a.txt
# touch important-documents/b.txt
# touch important-documents/c.txt


#### Run the script

# bash backup.sh important-documents .



######## Check the number of arguments

if [[ $# != 2 ]]
then
    echo "Usage: backup.sh target_directory destination_directory"
    exit 1
fi


######## Check that both directories exist

if [[ ! -d "$1" ]] || [[ ! -d "$2" ]]
then
    echo "Invalid directory path provided"
    exit 1
fi


target_directory=$1
destination_directory=$2

echo "$target_directory"
echo "$destination_directory"



######## Create a backup file name using the current time

current_time=$(date +%s)

backup_filename="backup-$current_time.tar.gz"



######## Obtain the absolute path of the destination directory

original_path=$(pwd)

cd "$destination_directory"
destination_path=$(pwd)

cd "$original_path"
cd "$target_directory"



######## Identify files modified within the previous 24 hours

yesterday=$((current_time - 24 * 60 * 60))

declare -a files_to_backup

for file in *
do
    if (( $(date -r "$file" +%s) > yesterday ))
    then
        files_to_backup+=("$file")
    fi
done



######## Create the backup and move it to the destination directory

tar -czvf "$backup_filename" "${files_to_backup[@]}"

mv "$backup_filename" "$destination_path"


