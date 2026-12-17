# Move to foldeR: is a script that creates a folder based on a file's name and moves it to this newly created folder
# Wherever file you right-click on and choose "Move.." it will:
#  1 create a local folder with the same file's name
#  2 move such fikle within the newly created folder
#
# To add the right_mpouse option, conf and run: 
#  reg add "HKCU\Software\Classes\*\shell\MoveToNamedFolder" /ve /d "Move to folder with same name" /f && reg add "HKCU\Software\Classes\*\shell\MoveToNamedFolder\command" /ve /d "powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass -File \"----C:\MoveToFolder.ps1----\" \"%%1\"" /f


param([string]$file)
if (Test-Path -LiteralPath $file -PathType Leaf) {
    $item = Get-Item -LiteralPath $file
    $newFolder = Join-Path $item.DirectoryName $item.BaseName
    New-Item -ItemType Directory -Path $newFolder -Force | Out-Null
    Move-Item -LiteralPath $file -Destination $newFolder -Force
}