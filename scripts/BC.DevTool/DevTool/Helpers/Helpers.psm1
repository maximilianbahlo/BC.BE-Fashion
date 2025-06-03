# get all ps1 file in the source folder
$ps1Files = Get-ChildItem -Path "$PSScriptRoot\Source" -Filter "*.ps1" -Recurse

# load all the ps1 files
foreach ($file in $ps1Files) {
    . $file.FullName
}