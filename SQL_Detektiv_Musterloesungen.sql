-- SQL Detektiv · Der Fall Nachtschicht
-- Musterlösungen für die Lehrkraft · SQLite · 47 Aufgaben
-- Im Spiel jeweils nur die SELECT-Abfrage ohne Kommentarzeilen einfügen.

-- ===========================================================================
-- 1 · SELECT – Der Tatort
-- ===========================================================================

-- 01  |  1.01
-- Die Mordakte nennt Leon Berger. Ermittle seine Personen-ID und seinen Wohnort.
-- Erklärung – Erst beide Namensbedingungen zusammen grenzen Leon Berger eindeutig ein. AND
-- verlangt, dass beide in derselben Zeile stimmen.
-- Kontrolle – 17 · Augsburg
SELECT person_id, wohnort
FROM personen
WHERE vorname = 'Leon'
    AND nachname = 'Berger';

-- 02  |  1.02
-- Suche im gesamten Kameraarchiv nach dem Textstück „fl“ an beliebiger Stelle der
-- Beschreibung. Zeige Zeitpunkt und Beschreibung.
-- Erklärung – Die beiden Prozentzeichen erlauben beliebigen Text vor und nach fl. Deshalb
-- trifft die Suche auch auf „Reflexion“ zu.
-- Kontrolle – 2 Ergebniszeilen
SELECT zeitpunkt, beschreibung
FROM kamerabilder
WHERE beschreibung LIKE '%fl%';

-- 03  |  1.03
-- Die Polizei prüft zunächst alle Zutritte zum Lager Nord, die NICHT vom Opfer (ID 17)
-- stammen. Zeige Person-ID und Zeitpunkt.
-- Erklärung – Der Ortsfilter beschränkt die Suche auf das Lager. Mit <> schließt man
-- sämtliche Einträge des Opfers aus.
-- Kontrolle – 45 Ergebniszeilen
SELECT person_id, zeitpunkt
FROM zutritte
WHERE ort = 'Lager Nord'
    AND person_id <> 17;

-- 04  |  1.04
-- Untersuche größere Geldtransfers: Zeige Sender-ID, Empfänger-ID und Betrag für alle
-- Überweisungen mit mehr als 5.000 Euro, aber weniger als 20.000 Euro.
-- Erklärung – Beide Grenzen sind offen. BETWEEN würde auch genau 5.000 und 20.000 Euro
-- einschließen.
-- Kontrolle – 2 Ergebniszeilen
SELECT sender_id, empfaenger_id, betrag_eur
FROM zahlungen
WHERE betrag_eur > 5000
    AND betrag_eur < 20000;

-- 05  |  1.05
-- Zeige für alle Orte am 16.10.2026 von 21:00 bis einschließlich 21:45 Uhr Personen-ID, Ort,
-- Zeitpunkt und Richtung.
-- Erklärung – BETWEEN schließt die beiden Zeitpunkte ein. Hier sind ausdrücklich alle Orte
-- relevant, auch das Büro.
-- Kontrolle – 4 Ergebniszeilen
SELECT person_id, ort, zeitpunkt, richtung
FROM zutritte
WHERE zeitpunkt BETWEEN '2026-10-16 21:00:00' AND '2026-10-16 21:45:00';

-- 06  |  1.06
-- Welche Personen betraten das Lager Nord? Zeige Person-ID, Zeitpunkt und Richtung; suche nur
-- Eingänge.
-- Erklärung – Der Ort allein liefert auch Ausgänge. Die zweite Bedingung lässt nur Eingänge
-- übrig.
-- Kontrolle – 16 Ergebniszeilen
SELECT person_id, zeitpunkt, richtung
FROM zutritte
WHERE ort = 'Lager Nord'
    AND richtung = 'Eingang';

-- 07  |  1.07
-- Die Ermittler sehen sich die Kameras vom Lager Nord ODER von der Ringstraße an. Zeige
-- Standort, Zeitpunkt und Beschreibung.
-- Erklärung – OR lässt eine Aufnahme zu, sobald einer der beiden Standorte passt. Mit AND
-- müsste die Aufnahme an zwei Orten zugleich entstanden sein.
-- Kontrolle – 174 Ergebniszeilen
SELECT standort, zeitpunkt, beschreibung
FROM kamerabilder
WHERE standort = 'Lager Nord'
    OR standort = 'Ringstraße';

-- 08  |  1.08
-- Vier Personen-IDs sind in der Ermittlungsakte markiert: 17, 44, 83 und 111. Zeige deren ID,
-- Vorname und Nachname.
-- Erklärung – IN prüft die ID gegen eine Liste. Die Reihenfolge der Liste bestimmt dabei
-- keine Sortierung.
-- Kontrolle – 4 Ergebniszeilen
SELECT person_id, vorname, nachname
FROM personen
WHERE person_id IN (17, 44, 83, 111);

-- 09  |  1.09
-- Liste die ersten 20 dunkelblauen (Farbwert „Dunkelblau“) Fahrzeuge alphabetisch nach
-- Kennzeichen auf. Gib Kennzeichen, Farbe und Halter-ID aus. Verwende ORDER BY und LIMIT.
-- Erklärung – Zuerst bleiben 25 dunkelblaue Fahrzeuge übrig. ORDER BY sortiert ihre
-- Kennzeichen, LIMIT übernimmt davon die ersten 20.
-- Kontrolle – 20 Ergebniszeilen
SELECT kennzeichen, farbe, halter_id
FROM fahrzeuge
WHERE farbe = 'Dunkelblau'
ORDER BY kennzeichen
LIMIT 20;

-- 10  |  1.10
-- Zeige für das Lager Nord am 16.10.2026 von 21:00 bis einschließlich 21:45 Uhr Personen-ID,
-- Zeitpunkt und Richtung. Sortiere mit ORDER BY chronologisch aufsteigend.
-- Erklärung – Beide Zeitgrenzen sind eingeschlossen. Erst ORDER BY bringt die Ereignisse
-- zuverlässig in zeitliche Reihenfolge.
-- Kontrolle – 3 Ergebniszeilen
SELECT person_id, zeitpunkt, richtung
FROM zutritte
WHERE ort = 'Lager Nord'
    AND zeitpunkt >= '2026-10-16 21:00:00'
    AND zeitpunkt <= '2026-10-16 21:45:00'
ORDER BY zeitpunkt;

-- ===========================================================================
-- 2 · Aggregatfunktionen – Die Nachtschicht
-- ===========================================================================

-- 11  |  2.01
-- Wann wurde am 16. Oktober der erste Zutritt zum Lager Nord protokolliert?
-- Erklärung – MIN liefert den frühesten Zeitpunkt nach dem Filtern. Die offene Obergrenze um
-- Mitternacht schließt den Folgetag aus.
-- Kontrolle – 2026-10-16 21:06:00
SELECT MIN(zeitpunkt)
FROM zutritte
WHERE ort = 'Lager Nord'
    AND zeitpunkt >= '2026-10-16 00:00:00'
    AND zeitpunkt < '2026-10-17 00:00:00';

-- 12  |  2.02
-- Wie hoch ist die größte Einzelüberweisung am 15.10.2026?
-- Erklärung – DATE entfernt die Uhrzeit. MAX sucht dadurch den Höchstbetrag des Vortags statt
-- des gesamten Bestands.
-- Kontrolle – 9800
SELECT MAX(betrag_eur)
FROM zahlungen
WHERE DATE(zeitpunkt) = '2026-10-15';

-- 13  |  2.03
-- Wie hoch ist der mittlere Betrag aller Überweisungen? Runde den Durchschnitt auf zwei
-- Nachkommastellen.
-- Erklärung – AVG berechnet zunächst den Mittelwert aller Zahlungen. ROUND rundet erst das
-- Endergebnis auf zwei Nachkommastellen.
-- Kontrolle – 663.01
SELECT ROUND(AVG(betrag_eur), 2)
FROM zahlungen;

-- 14  |  2.04
-- Wie viele Kameraeinträge gibt es insgesamt an der Ringstraße?
-- Erklärung – COUNT(*) zählt jede Aufnahme an der Ringstraße, auch wenn dieselbe Person
-- mehrfach zu sehen ist.
-- Kontrolle – 114
SELECT COUNT(*)
FROM kamerabilder
WHERE standort = 'Ringstraße';

-- 15  |  2.05
-- Wie hoch ist die kleinste Überweisung in der Bankakte?
-- Erklärung – MIN sucht den kleinsten Betrag im gesamten Bestand. Deshalb entfällt hier der
-- Datumsfilter.
-- Kontrolle – 31
SELECT MIN(betrag_eur)
FROM zahlungen;

-- 16  |  2.06
-- Wie viel Geld wurde am 15. Oktober, also am Tag vor dem Mord, insgesamt überwiesen?
-- Erklärung – SUM addiert die Einzelbeträge. Die nächste Mitternacht bildet die exklusive
-- Obergrenze des Vortags.
-- Kontrolle – 22475
SELECT SUM(betrag_eur)
FROM zahlungen
WHERE zeitpunkt >= '2026-10-15 00:00:00'
    AND zeitpunkt < '2026-10-16 00:00:00';

-- 17  |  2.07
-- Wann entstand am 16.10.2026 die letzte Kameraaufnahme am Lager Nord?
-- Erklärung – MAX liefert bei den einheitlich formatierten Zeitstempeln die späteste Aufnahme
-- des ausgewählten Tages und Standorts.
-- Kontrolle – 2026-10-16 21:39:00
SELECT MAX(zeitpunkt)
FROM kamerabilder
WHERE standort = 'Lager Nord'
    AND zeitpunkt >= '2026-10-16 00:00:00'
    AND zeitpunkt < '2026-10-17 00:00:00';

-- 18  |  2.08
-- Wie viele Eingänge ins Lager Nord gab es am 16.10.2026 zwischen 21:00 und 21:45 Uhr
-- einschließlich?
-- Erklärung – COUNT(*) zählt Ereignisse. Der Richtungsfilter verhindert, dass der Ausgang als
-- weiterer Eingang mitgezählt wird.
-- Kontrolle – 2
SELECT COUNT(*)
FROM zutritte
WHERE ort = 'Lager Nord'
    AND richtung = 'Eingang'
    AND zeitpunkt >= '2026-10-16 21:00:00'
    AND zeitpunkt <= '2026-10-16 21:45:00';

-- 19  |  2.09
-- Wie viele verschiedene Personen sendeten mindestens eine Zahlung über 5.000 Euro? Gib nur
-- die Anzahl aus.
-- Erklärung – WHERE wählt die hohen Zahlungen aus. DISTINCT stellt sicher, dass ein mehrfach
-- vorkommender Sender nur einmal zählt.
-- Kontrolle – 2
SELECT COUNT(DISTINCT sender_id)
FROM zahlungen
WHERE betrag_eur > 5000;

-- ===========================================================================
-- 3 · GROUP BY – Das Muster
-- ===========================================================================

-- 20  |  3.01
-- Wie viele Ereignisse gibt es an jedem Zutrittsort? Zeige Ort und Anzahl.
-- Erklärung – GROUP BY bildet pro Ort eine Gruppe. COUNT(*) zählt die Ereignisse innerhalb
-- jeder Gruppe.
-- Kontrolle – 2 Ergebniszeilen
SELECT ort, COUNT(*)
FROM zutritte
GROUP BY ort;

-- 21  |  3.02
-- Wie verteilen sich die Zutritte nach Richtung? Zeige Richtung und Anzahl.
-- Erklärung – Gruppiert wird nur nach Richtung. Deshalb werden Eingänge aus verschiedenen
-- Orten gemeinsam gezählt.
-- Kontrolle – 2 Ergebniszeilen
SELECT richtung, COUNT(*)
FROM zutritte
GROUP BY richtung;

-- 22  |  3.03
-- Wann entstand je Kamerastandort die letzte Aufnahme? Zeige Standort und letzten Zeitpunkt.
-- Erklärung – MAX wird für jeden Standort getrennt berechnet. So erhält auch eine Kamera mit
-- älteren Bildern ihren eigenen letzten Zeitpunkt.
-- Kontrolle – 3 Ergebniszeilen
SELECT standort, MAX(zeitpunkt)
FROM kamerabilder
GROUP BY standort;

-- 23  |  3.04
-- Wie viele Fahrzeuge gibt es von jeder Farbe? Zeige Farbe und Anzahl.
-- Erklärung – Jede Farbe bildet eine Gruppe. Die Summe aller Gruppenhäufigkeiten muss der
-- Fahrzeugzahl entsprechen.
-- Kontrolle – 4 Ergebniszeilen
SELECT farbe, COUNT(*)
FROM fahrzeuge
GROUP BY farbe;

-- 24  |  3.05
-- Wie viele unterschiedliche Personen besuchten jedes Studio? Zeige Studio und Anzahl.
-- Erklärung – COUNT(DISTINCT person_id) zählt wiederholte Besuche derselben Person im selben
-- Studio nur einmal.
-- Kontrolle – 2 Ergebniszeilen
SELECT studio, COUNT(DISTINCT person_id)
FROM fitness_checkins
GROUP BY studio;

-- 25  |  3.06
-- Welche Aktivitätsarten kommen mehrfach vor? Zeige Art und Anzahl. Verwende HAVING.
-- Erklärung – HAVING prüft die Anzahl nach der Gruppenbildung. Eine nur einmal vorkommende
-- Aktivitätsart entfällt.
-- Kontrolle – 2 Ergebniszeilen
SELECT art, COUNT(*)
FROM social_aktivitaeten
GROUP BY art
HAVING COUNT(*) > 1;

-- 26  |  3.07
-- Ermittle die höchste Einzelzahlung pro Sender mit Zahlungen. Zeige Sender-ID und
-- Höchstbetrag.
-- Erklärung – MAX liefert pro Sender die größte Einzelzahlung. Mehrere kleine Beträge werden
-- hier nicht addiert.
-- Kontrolle – 33 Ergebniszeilen
SELECT sender_id, MAX(betrag_eur)
FROM zahlungen
GROUP BY sender_id;

-- 27  |  3.08
-- Wie hoch ist die gesamte versendete Geldsumme je Absender? Zeige Sender-ID und Summe.
-- Erklärung – SUM berücksichtigt jede Zahlung eines Senders. Auch gleich hohe Überweisungen
-- zählen jeweils mit.
-- Kontrolle – 33 Ergebniszeilen
SELECT sender_id, SUM(betrag_eur)
FROM zahlungen
GROUP BY sender_id;

-- 28  |  3.09
-- Welche Absender haben insgesamt mehr als 5.000 Euro versendet? Zeige ihre IDs und die
-- Summen. Nutze HAVING.
-- Erklärung – HAVING prüft die Gesamtsumme. Ein WHERE auf Einzelbeträge würde Sender
-- übersehen, die erst zusammen über 5.000 Euro kommen.
-- Kontrolle – 4 Ergebniszeilen
SELECT sender_id, SUM(betrag_eur)
FROM zahlungen
GROUP BY sender_id
HAVING SUM(betrag_eur) > 5000;

-- 29  |  3.10
-- Zähle die Ereignisse am 16.10.2026 von 21:00 bis einschließlich 21:45 Uhr je Ort und
-- Richtung. Zeige Ort, Richtung und Anzahl.
-- Erklärung – WHERE grenzt die Zeit ein. Jede Kombination aus Ort und Richtung bildet
-- anschließend eine eigene Gruppe.
-- Kontrolle – 3 Ergebniszeilen
SELECT ort, richtung, COUNT(*)
FROM zutritte
WHERE zeitpunkt >= '2026-10-16 21:00:00'
    AND zeitpunkt <= '2026-10-16 21:45:00'
GROUP BY ort, richtung;

-- ===========================================================================
-- 4 · JOIN – Die Namen hinter den Akten
-- ===========================================================================

-- 30  |  4.01
-- Wer betrat das Lager Nord am 16.10.2026 um 21:14 Uhr? Zeige Vorname, Nachname und
-- Zeitpunkt.
-- Erklärung – Die Personen-ID verknüpft den Protokolleintrag mit dem Namen. Ort, Zeit und
-- Richtung grenzen den gesuchten Eingang ein.
-- Kontrolle – Mira · Keller · 2026-10-16 21:14:00
SELECT p.vorname, p.nachname, z.zeitpunkt
FROM personen p
JOIN zutritte z
    ON p.person_id = z.person_id
WHERE z.ort = 'Lager Nord'
    AND z.zeitpunkt = '2026-10-16 21:14:00'
    AND z.richtung = 'Eingang';

-- 31  |  4.02
-- Zähle mit GROUP BY für den 16.10.2026 die Kameraerkennungen je erkannter Person. Zeige
-- Personen-ID, Vorname, Nachname und Anzahl.
-- Erklärung – Jedes erkannte Bild zählt einmal. Die Personen-ID in der Gruppierung
-- verhindert, dass Namensgleiche zusammenfallen.
-- Kontrolle – 83 · Mira · Keller · 2
SELECT p.person_id, p.vorname, p.nachname, COUNT(*)
FROM personen p
JOIN kamerabilder k
    ON k.erkannte_person_id = p.person_id
WHERE DATE(k.zeitpunkt) = '2026-10-16'
GROUP BY p.person_id, p.vorname, p.nachname;

-- 32  |  4.03
-- Wer beantragte die Zulassung für A-MK 783? Verbinde Fahrzeuge, Zulassungen und Personen.
-- Zeige Vorname, Nachname und Zulassungsdatum.
-- Erklärung – Über das Kennzeichen findet man das Fahrzeug und darüber die Zulassung. Für den
-- Namen zählt die Antragsteller-ID aus der Zulassung.
-- Kontrolle – Mira · Keller · 2026-09-02
SELECT p.vorname, p.nachname, z.datum
FROM zulassungen z
JOIN fahrzeuge f
    ON z.fahrzeug_id = f.fahrzeug_id
JOIN personen p
    ON z.antragsteller_id = p.person_id
WHERE f.kennzeichen = 'A-MK 783';

-- 33  |  4.04
-- Welche der Personen 17, 44, 83 und 111 haben am 16.10.2026 keinen Studio-Check-in? Verwende
-- LEFT JOIN. Zeige ID, Vorname und Nachname.
-- Erklärung – Das Datum gehört in ON. So bleiben auch Personen ohne passenden Tagesbesuch
-- erhalten. IS NULL erkennt die fehlende Zuordnung.
-- Kontrolle – 2 Ergebniszeilen
SELECT p.person_id, p.vorname, p.nachname
FROM personen p
LEFT JOIN fitness_checkins f
    ON f.person_id = p.person_id
    AND DATE(f.checkin) = '2026-10-16'
WHERE p.person_id IN (17, 44, 83, 111)
    AND f.checkin_id IS NULL;

-- 34  |  4.05
-- Wer schrieb Leon Berger (17) am 16.10.2026 mit dem Betreff „Die Unterlagen“? Zeige Vor- und
-- Nachname des Absenders, dann Vor- und Nachname des Empfängers und den Betreff.
-- Erklärung – Die Aliase a und e geben derselben Personentabelle zwei Rollen. Jede Rolle hat
-- eine eigene Verknüpfung zur Nachricht.
-- Kontrolle – Mira · Keller · Leon · Berger · Die Unterlagen
SELECT a.vorname, a.nachname, e.vorname, e.nachname, n.betreff
FROM nachrichten n
JOIN personen a
    ON n.absender_id = a.person_id
JOIN personen e
    ON n.empfaenger_id = e.person_id
WHERE n.zeitpunkt >= '2026-10-16 00:00:00'
    AND n.zeitpunkt < '2026-10-17 00:00:00'
    AND n.empfaenger_id = 17
    AND n.betreff = 'Die Unterlagen';

-- ===========================================================================
-- 5 · Subselect – Das falsche Alibi
-- ===========================================================================

-- 35  |  5.01
-- Finde alle Personen, für die am 16. Oktober ein Zutritt zum Lager Nord protokolliert wurde
-- – ohne JOIN. Zeige ID, Vorname und Nachname.
-- Erklärung – Die Unterabfrage liefert die am Lager erfassten IDs. IN prüft jede Person
-- einmal, selbst wenn ihre ID mehrfach im Protokoll steht.
-- Kontrolle – 2 Ergebniszeilen
SELECT person_id, vorname, nachname
FROM personen
WHERE person_id IN (
    SELECT person_id
    FROM zutritte
    WHERE ort = 'Lager Nord'
        AND zeitpunkt >= '2026-10-16 00:00:00'
        AND zeitpunkt < '2026-10-17 00:00:00'
);

-- 36  |  5.02
-- Wer checkte am 16.10.2026 in einem Studio ein und betrat am selben Tag zwischen 21:00 und
-- 21:45 Uhr das Lager Nord? Zeige ID, Vorname und Nachname.
-- Erklärung – Beide IN-Bedingungen müssen zutreffen. Ein Studiobesuch am selben Tag belegt
-- keine Anwesenheit während der Tatzeit.
-- Kontrolle – 83 · Mira · Keller
SELECT person_id, vorname, nachname
FROM personen
WHERE person_id IN (
    SELECT person_id
    FROM fitness_checkins
    WHERE checkin >= '2026-10-16 00:00:00'
        AND checkin < '2026-10-17 00:00:00'
)
AND person_id IN (
    SELECT person_id
    FROM zutritte
    WHERE ort = 'Lager Nord'
        AND richtung = 'Eingang'
        AND zeitpunkt >= '2026-10-16 21:00:00'
        AND zeitpunkt <= '2026-10-16 21:45:00'
);

-- 37  |  5.03
-- Welche Zahlungen am 15.10.2026 waren höher als der Durchschnitt aller Zahlungen im gesamten
-- Bestand? Zeige Sender-ID und Betrag.
-- Erklärung – Die Unterabfrage berechnet einen einzigen Vergleichswert über alle Zahlungen.
-- Nur die äußere Abfrage ist auf den Vortag beschränkt.
-- Kontrolle – 6 Ergebniszeilen
SELECT sender_id, betrag_eur
FROM zahlungen
WHERE DATE(zeitpunkt) = '2026-10-15'
    AND betrag_eur > (
    SELECT AVG(betrag_eur)
    FROM zahlungen
);

-- ===========================================================================
-- 6 · Finale – Die Beweiskette
-- ===========================================================================

-- 38  |  6.01
-- Identifiziere das Opfer eindeutig: Zeige ID, Vorname, Nachname und Wohnort von Leon Berger.
-- Erklärung – Aus Aufgabe 01 ist die ID 17 bekannt. Der Primärschlüssel identifiziert das
-- Opfer unabhängig von Namensgleichheiten.
-- Kontrolle – 17 · Leon · Berger · Augsburg
SELECT person_id, vorname, nachname, wohnort
FROM personen
WHERE person_id = 17;

-- 39  |  6.02
-- Rekonstruiere alle Zutrittsereignisse am Lager Nord am 16.10.2026. Zeige Vorname, Nachname,
-- Zeitpunkt und Richtung. Sortiere mit ORDER BY chronologisch aufsteigend.
-- Erklärung – Der JOIN ergänzt jeden Zutritt um den Namen. ORDER BY ordnet die drei
-- Ereignisse vom frühesten zum spätesten.
-- Kontrolle – 3 Ergebniszeilen
SELECT p.vorname, p.nachname, z.zeitpunkt, z.richtung
FROM zutritte z
JOIN personen p
    ON z.person_id = p.person_id
WHERE z.ort = 'Lager Nord'
    AND z.zeitpunkt >= '2026-10-16 00:00:00'
    AND z.zeitpunkt < '2026-10-17 00:00:00'
ORDER BY z.zeitpunkt;

-- 40  |  6.03
-- Zähle am Lager Nord die Ereignisse am 16.10.2026 von 21:00 bis einschließlich 21:45 Uhr
-- getrennt nach Richtung. Zeige Richtung und Anzahl.
-- Erklärung – Nach dem Orts- und Zeitfilter bleiben drei Ereignisse. Die Gruppierung trennt
-- zwei Eingänge von einem Ausgang.
-- Kontrolle – 2 Ergebniszeilen
SELECT richtung, COUNT(*)
FROM zutritte
WHERE ort = 'Lager Nord'
    AND zeitpunkt >= '2026-10-16 21:00:00'
    AND zeitpunkt <= '2026-10-16 21:45:00'
GROUP BY richtung;

-- 41  |  6.04
-- Zeige alle Kameraerkennungen am 16.10.2026 ab 21:30 Uhr. Gib Vorname, Nachname, Standort,
-- Zeitpunkt und Beschreibung aus. Sortiere mit ORDER BY chronologisch aufsteigend.
-- Erklärung – Die erkannte Personen-ID verbindet Kamera und Meldeakte. Die zeitliche
-- Sortierung zeigt zuerst das Lager, danach die Ringstraße.
-- Kontrolle – 2 Ergebniszeilen
SELECT p.vorname, p.nachname, k.standort, k.zeitpunkt, k.beschreibung
FROM kamerabilder k
JOIN personen p
    ON k.erkannte_person_id = p.person_id
WHERE k.zeitpunkt >= '2026-10-16 21:30:00'
    AND k.zeitpunkt < '2026-10-17 00:00:00'
ORDER BY k.zeitpunkt;

-- 42  |  6.05
-- Wer ist als Halter von A-MK 783 registriert? Zeige Vorname, Nachname und Kennzeichen.
-- Erklärung – Für die Halterfrage ist halter_id entscheidend. Die Antragsteller-ID aus
-- Aufgabe 32 beschreibt eine andere Rolle.
-- Kontrolle – Mira · Keller · A-MK 783
SELECT p.vorname, p.nachname, f.kennzeichen
FROM personen p
JOIN fahrzeuge f
    ON p.person_id = f.halter_id
WHERE f.kennzeichen = 'A-MK 783';

-- 43  |  6.06
-- Zeige alle Check-in-Posts am 16.10.2026. Gib Vorname, Nachname, Inhalt und Zeitpunkt aus.
-- Erklärung – Die Aktivitätsart grenzt den Check-in-Post ein. Der Veröffentlichungszeitpunkt
-- allein belegt keinen Aufenthalt im Studio.
-- Kontrolle – Mira · Keller · Heute Abend: Training im Studio West. · 2026-10-16 20:41:00
SELECT p.vorname, p.nachname, s.inhalt, s.zeitpunkt
FROM social_aktivitaeten s
JOIN personen p
    ON s.person_id = p.person_id
WHERE s.art = 'Check-in'
    AND DATE(s.zeitpunkt) = '2026-10-16';

-- 44  |  6.07
-- Prüfe den echten Fitnessstudio-Zeitraum am Tattag für den Verfasser des Posts (Person 83):
-- Studio, Check-in, Checkout.
-- Erklärung – Check-in und Checkout begrenzen den tatsächlichen Besuch. Er endete vor Beginn
-- des Tatfensters um 21 Uhr.
-- Kontrolle – Studio West · 2026-10-16 19:55:00 · 2026-10-16 20:12:00
SELECT studio, checkin, checkout
FROM fitness_checkins
WHERE person_id = 83
    AND checkin >= '2026-10-16 00:00:00'
    AND checkin < '2026-10-17 00:00:00';

-- 45  |  6.08
-- Lies den Nachrichtenwechsel zwischen Leon (17) und der verdächtigen Person (83) am 16.
-- Oktober: Absender-ID, Empfänger-ID, Inhalt, Zeitpunkt – mit ORDER BY chronologisch
-- aufsteigend.
-- Erklärung – Die beiden Senderichtungen stehen in einer gemeinsamen Klammer. Dadurch gilt
-- der Datumsfilter für beide Richtungen.
-- Kontrolle – 2 Ergebniszeilen
SELECT absender_id, empfaenger_id, inhalt, zeitpunkt
FROM nachrichten
WHERE ((absender_id = 17
    AND empfaenger_id = 83)
    OR (absender_id = 83
    AND empfaenger_id = 17))
    AND zeitpunkt >= '2026-10-16 00:00:00'
    AND zeitpunkt < '2026-10-17 00:00:00'
ORDER BY zeitpunkt;

-- 46  |  6.09
-- Zeige für alle Zahlungen über 5.000 Euro am 15.10.2026 Sender-ID, Empfänger-ID, Betrag und
-- Verwendungszweck.
-- Erklärung – Die Schwelle allein liefert mehrere Zahlungen. Der Verwendungszweck hilft, die
-- auffällige von der gewöhnlichen Zahlung zu unterscheiden.
-- Kontrolle – 2 Ergebniszeilen
SELECT sender_id, empfaenger_id, betrag_eur, verwendungszweck
FROM zahlungen
WHERE zeitpunkt >= '2026-10-15 00:00:00'
    AND zeitpunkt < '2026-10-16 00:00:00'
    AND betrag_eur > 5000;

-- 47  |  6.10
-- Belege alle drei Spuren in einer Abfrage. Wer betrat das Lager Nord am 16.10.2026 zwischen
-- 21:00 und 21:45 Uhr, wurde dort im selben Zeitraum von einer Kamera erkannt und überwies am
-- 15.10.2026 mehr als 5.000 Euro? Zeige ID, Vorname und Nachname.
-- Erklärung – Die drei IN-Bedingungen bilden eine Schnittmenge. Nur wer alle drei Spuren
-- erfüllt, erscheint im Ergebnis.
-- Kontrolle – 83 · Mira · Keller
SELECT person_id, vorname, nachname
FROM personen
WHERE person_id IN (
    SELECT person_id
    FROM zutritte
    WHERE ort = 'Lager Nord'
        AND richtung = 'Eingang'
        AND zeitpunkt >= '2026-10-16 21:00:00'
        AND zeitpunkt <= '2026-10-16 21:45:00'
)
AND person_id IN (
    SELECT erkannte_person_id
    FROM kamerabilder
    WHERE standort = 'Lager Nord'
        AND zeitpunkt >= '2026-10-16 21:00:00'
        AND zeitpunkt <= '2026-10-16 21:45:00'
)
AND person_id IN (
    SELECT sender_id
    FROM zahlungen
    WHERE DATE(zeitpunkt) = '2026-10-15'
        AND betrag_eur > 5000
);

-- Schlussakte · Personen-ID 83 · Mira Keller
