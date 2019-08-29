## Bekannte Probleme und Workarrounds

### Formular für Auswahl der Prüfungen "hängt" nach der Passwort-Eingabe 

Dieses Verhalten wird oftmals durch Verbindungsprobleme oder "eingeschlafene" Fileserver verursacht. Prüfen Sie zunächst:

1. Funktioniert der PING auf den Server?
2. Können Sie sich per Windows-Explorer mit dem Server verbinden? (z.B. openshare)

Beide Punkte müssen funktionieren, damit Sie mit ECMan arbeiten können. Im Fehlerfall wenden Sie sich bitte an die IT.
Bei fehlerhafter Eingabe von  Benutzername bzw. Passwort wird eine entsprechende Fehlermeldung angezeigt.

### Client-PCs werden nicht gefunden

1. Der erforderliche **Windows-Remotemanagement** Dienst startet stark **zeitverzögert**. Bitte nach dem Starten der Client-PCs zwei, drei Minuten warten. Am Client - PC prüfen, ob der Windows-Remotemanagement-Dienst aktiv ist. Ggf. Firewall deaktivieren und mit ECMan erneut scannen.
2. Ping funktioniert? Wenn ja ist unter Umständen das Setup-Skript nicht auf den Client-PCs installiert.

### Client-PCs werden gefunden und rot markiert

1. "Frisch erstellte" Client-PCs haben zwar den student-Benutzer, aber noch kein HOME-Verzeichnis für diesen angelegt. Im Tooltip für den rot hinterlegten PC erscheint `STATE_STUDENT_ACCOUNT_NOT_READY`. Erstmaliges Anmelden mit dem student-Benutzer und erneutes Scannen des Netzwerks löst das Problem.
2. Als Hostname wird `invalid remote user--` angezeigt: Die Zugangsdaten für Remotemanagement-Benutzer stimmen nicht. Fragen Sie den Ersteller der Client-Images.

### Blauer Startbildschirm statt Photo mit Kandidatennamen

Client-PCs zeigen (manchmal) blauen Schirm statt Kandidatennamen nach dem Starten, und es ist nicht der *Blue Screen of Death*.

Bugfix für Windows-Problem: auf "anderer Nutzer anmelden" klicken, dann wird das Hintergrundbild für den Anmeldebildschirm neu geladen und der Kandidatenname erscheint.

