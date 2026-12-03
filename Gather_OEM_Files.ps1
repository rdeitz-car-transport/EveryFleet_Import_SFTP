###############################################################################
# Script : Gather_OEM_Files.ps1
# Purpose: To copy files received from OEM's and upload them to EveryFleet.
#          This script will then make a call to the Out-FTP-EveryFleet.ps1 
#          script to do the actual upload of the data to EveryFleet.
# Author : Bob Deitz
# Created: 11/24/2026
# Updated: 12/2/2026 Bob Deitz Removed the section to get files from the archive.
#                              This is now being handled by the original BAT files.
###############################################################################

# Type in the OEM name at the command line when running this script.
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$OEM
)

# Begin Script ################################################################

# File that will capture the filenames being sent.
$FilesSent = "C:\FileWatch\Script\EveryFleet_SFTP\$OEM\FilesSent.txt"

# Destination where the files will be sent prior to upload to EveryFleet.
$DestinationPath = "C:\FileWatch\Script\EveryFleet_SFTP\$OEM\Import"

# Gather the list of files being sent during this run.
$FilesBeingSent = Get-ChildItem -Path $DestinationPath -File

# Upload the files to EveryFleet.
# Write-Host "Beginning Upload..."
Write-Host "Uploading files..."
Start-Process powershell.exe "C:\FileWatch\Script\EveryFleet_SFTP\Out-FTP-EveryFleet.ps1 $OEM" -Wait
# Write-Host "Upload Complete."

# Remove the files from the import folder after being sent.
foreach ($item in $FilesBeingSent){
    # Write the file name to the FilesSent.txt file.
    $Output = $item.Name + "   |   " + $item.LastWriteTime
    Add-Content -Path $FilesSent -Value $Output

	# Delete the individual files from the import folder.
	$item.delete()
}

Write-Host "Script complete."
# End Script ##################################################################
