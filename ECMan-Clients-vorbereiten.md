Clients für die ECMan-Deploymentsoftware müssen vor erstmaliger Benutzung das `ConfigureRemoteForAnsible.ps1` Skript ausführen.

Dieses Skript erledigt folgende Aufgaben

1. Windows Remotemanagementservice aktivieren
2. Ports für den Windows Remotemanagementservice freigeben
3. administrativen EC-Man Benutzer angelegen
4. Benutzer "student" anlegen
5. imagemagick installieren
6. Zertifikate für verschlüsselte Datenübertragung erstellen

**Namen und Passwörter für o.g. Benutzer sollten vor dem Einspielen des Skripts im Skript selbst angepasst werden.**

# LB-ClientPC - Konfiguration

Nach dem Ausführen* des ConfigureRemotingForAnsible.ps1 Skripts auf dem Client-Image sind folgende Anpassungen sinnvoll:

1. Hinzufügen des *Papierkorb-bei-Anmeldung-leeren* - Skripts zur entsprechenden Group-Policy 
  ![](https://github.com/greenorca/ECMan/tree/master/client_scripts/ECManClient-configureGPOLogon.png)
3. Deaktivieren der Anzeige zuletzt geöffneter Dokumente und Ordner 
  ![](https://github.com/greenorca/ECMan/tree/master/client_scripts/ECManClient-disableRecentDocuments.png)

ist das Skript nicht ausführbar, bitte vorab folgenden Powershell-Befehl ausführen: `Set-ExecutionPolicy unrestricted`