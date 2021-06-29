# LB-ClientPC - Konfiguration

Clients für die ECMan-Deploymentsoftware müssen vor erstmaliger Benutzung das `ConfigureRemoteForAnsible.ps1` Skript ausführen. Dieses Skript erledigt folgende Aufgaben:

1. Windows Remotemanagementservice aktivieren
2. Ports für den Windows Remotemanagementservice freigeben
3. administrativen EC-Man Benutzer angelegen
4. Benutzer "student" anlegen
5. imagemagick installieren
6. Zertifikate für verschlüsselte Datenübertragung erstellen

Ist das Skript nicht ausführbar, vorab folgenden Powershell-Befehl ausführen: `Set-ExecutionPolicy unrestricted`
**Namen und Passwörter für o.g. Benutzer sollten vor dem Einspielen des Skripts im Skript selbst angepasst werden.**

Nach dem Ausführen des ConfigureRemotingForAnsible.ps1 Skripts auf dem Client-Image sind folgende Anpassungen sinnvoll:

1. Hinzufügen des *clear-trash* - Powershell-Skripts zur entsprechenden Group-Policy 

  ![](https://github.com/greenorca/ECMan/blob/master/client_scripts/ECManClient-configureGPOLogon.png)

3. Deaktivieren der Anzeige zuletzt geöffneter Dokumente und Ordner 

  ![](https://github.com/greenorca/ECMan/blob/master/client_scripts/ECManClient-disableRecentDocuments.png)

4. administrativen Benutzer "verstecken": in Registry im Pfad `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` einen neuen Schlüssel `SpecialAccounts` und darin den Schlüssel `UserList` hinzufügen. In der UserList den DWORD32-bit-Wert winrm hinzufügen. Wert auf 0 setzen.

