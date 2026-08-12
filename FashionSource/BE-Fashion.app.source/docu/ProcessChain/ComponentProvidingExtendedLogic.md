# Erweiterte Beistellungslogik

## Zweck

Das Setup-Feld `Enable Extended Component Providing Logic` steuert die neue Branch-Logik in der Beistellung überall dort, wo sich fachliches Verhalten geändert hat.

Wenn das Feld **deaktiviert** ist, bleibt das bisherige Registrierungsverhalten aktiv.

Wenn das Feld **aktiviert** ist, gelten zusätzlich folgende Erweiterungen:

- `Komponenten holen` reduziert die auswählbare Menge der Bestellkomponentenzeilen um bereits registrierte, aber noch nicht vollständig gebuchte Umlagerungsmengen aus anderen Beistellungsbelegen.
- Beim Abschluss wird verhindert, dass zusätzliche Beistellmengen doppelt verbraucht werden, wenn ein Teil dieser Zusatzmenge bereits über Umlagerungen beim Produzenten angekommen ist.
- In der Beistellung kann die Charge jetzt gezielt ausgewählt werden. Dabei kann entweder eine Charge für die Umlagerung aus dem Komponentenlager oder eine Charge gewählt werden, die bereits beim Produzenten liegt.
- Beim Abschluss des FA wird die restliche bereits beigestellte, aber noch nicht verbrauchte Ware ausgebucht.

## Was Nicht Vom Häkchen Gesteuert Wird

Die verbesserte Transparenz in den Beistellungs-Posten ist immer aktiv, da sie nur die Lesbarkeit verbessert und keine Mengenlogik verändert.

- Die Posten zeigen eine klarere Zuordnung an.
- Der Einkaufsbelegtyp bleibt leer, wenn kein Einkaufsbezug vorhanden ist, statt einen irreführenden Standardwert anzuzeigen.
- Die Chargenauswahl in der Beistellung unterstützt die Trennung zwischen Umlagerungscharge und Charge im Produzentenlager.

## Fachlicher Hintergrund

Die erweiterte Logik wurde für Konstellationen mit folgendem Ablauf eingeführt:

1. Eine Beistellungszeile enthält Bedarfsmenge und zusätzliche Beistellmenge.
2. Umlagerungsausgänge werden in Teillieferungen gebucht.
3. Wareneingänge werden ebenfalls in Teillieferungen gebucht.
4. Die Bestellung wird storniert und anschließend abgeschlossen.

Ohne die erweiterte Logik konnte es dabei vorkommen, dass ein Teil der zusätzlichen Beistellmenge beim Abschluss doppelt verbraucht wurde, obwohl dieser Anteil bereits durch frühere Umlagerungen gedeckt war.

## Empfehlung

Das Häkchen sollte nur für Kunden oder Testszenarien aktiviert werden, die das neue Beistellungsverhalten bewusst nutzen sollen.

Vor einer Aktivierung in Produktion sollten mindestens diese Prozessvarianten geprüft werden:

- direkte Beistellung aus Produzentenbestand ohne Umlagerung
- Umlagerungen mit Teillieferungen
- Wareneingänge mit Teillieferungen
- Storno plus finaler Abschluss