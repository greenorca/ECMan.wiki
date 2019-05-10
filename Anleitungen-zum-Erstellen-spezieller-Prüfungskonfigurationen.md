# Anleitungen zum Erstellen spezieller Prüfungskonfigurationen
ECMan sucht nach dem Kopieren der Prüfungsdaten auf dem Desktop der Client-PCs nach einer Datei `runner.ps1`. Ist dieses Powershell-Skript vorhanden, wird es lokal ausgeführt. Nachfolgend zwei Vorlagen für runner.ps1 - Skripte


## Gezippte Prüfungsdaten entpacken

```
# prep script to extract zip archives plus eventually create shortcuts
# may be useful for portable apps like ZEAL 

$ScriptDir = Split-Path $script:MyInvocation.MyCommand.Path

Set-Location -Path $ScriptDir

Write-Host $ScriptDir

foreach ($zipfile in (Get-ChildItem -Path $ScriptDir | Where { $_.Name -match "zip" })){ 
    Write-Host $zipfile 
    Expand-Archive $zipfile (Get-Item -Path $ScriptDir ).Parent.Parent.FullName -Force
    Remove-Item $zipfile -Force
    }
    
# example how to create a shortcut for eclipse 
# $objShell = New-Object -ComObject ("WScript.Shell")
# $objShortCut = $objShell.CreateShortcut("C:\Users\student\Desktop\" + "\Eclipse.lnk")
# $objShortCut.TargetPath="C:\Users\student\eclipse\eclipse.exe"
# $objShortCut.Save()
   
# remove this very script
Remove-Item $MyInvocation.InvocationName
```

## MySQL-Datenbanken aus Skripten vorinstallieren

In den Prüfungsordner enthaltene SQL-Skripte werden gesucht und ausgeführt. SQL-Skripte sollten mit den einschlägigen Befehlen beginnen:

```sql
DROP DATABASE IF EXISTS db_name;
CREATE DATABASE db_name;
USE db_name;
```

**Achtung:** Vorab werden alle vorhandnen Nicht-Systemdatenbanken gelöscht.

### Vorraussetzungen:

1. MySQL-Server ( >= 5.7) ist installiert
2. PATH_Variable enthält Pfad zu den mysql-Binaries
3. MySQL-Server wird automatisch von Windows gestartet

### Beispiel-Skript (runner.ps1)

```
# prep script for mysql-based database module exams 
# first clean existing non-system DBs from mysql
# then install sql script from desktop and remove them

$scriptDir = Split-Path $script:MyInvocation.MyCommand.Path
Set-Location -Path $scriptDir

$default_dbs="information_schema","mysql","performance_schema","sys"
$dbs=(mysql -u root -proot -N -e "SHOW DATABASES;") 2> $null #suppress warnings

foreach ($db in $dbs){
    if ( $db -notin $default_dbs ){
        mysqladmin -u root -proot -f drop $db 2> $null
        Write-Host "dropped: $db"
    }
}

foreach ($db in (Get-ChildItem -Path $scriptDir | Where { $_.Name -match "\.sql"})){
    $script = $db.FullName
    $dosCommand = "mysql -u root -proot < $script" # hack, powershell throws error for "<"
    Write-Host $dosCommand
    cmd /C $dosCommand 2> $null
    Remove-Item $db
}

# remove this very script itself
Remove-Item $MyInvocation.InvocationName
```