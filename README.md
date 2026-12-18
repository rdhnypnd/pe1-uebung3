# PE1 Übung 3: Code-Qualität und CI/CD

Nico Puhalj (st188435)

## Inhalt

| Pfad | Aufgabe | Inhalt |
| --- | --- | --- |
| `NumberCalculator.java` | 3.2 | Klasse nach den Formatierungs-Richtlinien, Änderungen sind kommentiert |
| `original/NumberCalculator.java` | 3.2 | Ursprüngliche Klasse aus dem Übungsblatt (zum Vergleich und Testen) |
| `linter/lint.sh` | 3.3 | Linter in Bash |
| `.github/workflows/java-lint.yml` | 3.4 | Workflow: Java installieren, kompilieren, Linter ausführen |
| `.github/workflows/holiday-countdown.yml` | 3.5 | Workflow: Wochentag und Tage bis Weihnachten |
| `abgabe/java-lint-*` | 3.4 | Workflow-Log (ZIP und Text) und Screenshot des Runs auf github.com |
| `abgabe/holiday-countdown-*` | 3.5 | Workflow-Log (ZIP und Text) und Screenshot des Runs auf github.com |

Die Workflows wurden auf github.com getestet (<https://github.com/rdhnypnd/pe1-uebung3>), weil das
TIK-GitHub keine Actions ausführt.

## Linter (Aufgabe 3.3)

Der Linter ist ein Bash-Skript und prüft eine `.java`-Datei auf vier Eigenschaften:

1. Anzahl der Zeilen
2. Anzahl der definierten Methoden
3. Anzahl der Vorkommen von `System.out.println`
4. Anzahl der Verstöße gegen Richtlinie (2), also fehlende Leerzeichen um `=`, `+`, `-`, `*`, `/`

### Ausführen

Voraussetzung ist Bash mit den üblichen Werkzeugen `grep`, `sed` und `wc` (Linux, macOS,
unter Windows z. B. Git Bash). Im Hauptverzeichnis des Repositorys:

```sh
bash linter/lint.sh NumberCalculator.java
```

Das Skript erwartet genau eine Datei als Argument. Fehlt das Argument oder gibt es die Datei
nicht, gibt es eine Fehlermeldung aus und endet mit Exit-Code 1.

### Beispielausgabe

Für die ursprüngliche Klasse (`bash linter/lint.sh original/NumberCalculator.java`):

```
Zeilen: 26
Methoden: 2
System.out.println Vorkommen: 2
Verstöße gegen Formatierungsrichtlinie (2): 5
```

Für die verbesserte Klasse meldet der Linter 0 Verstöße.

### Wie geprüft wird

- **Zeilen:** `wc -l` zählt die Zeilenumbrüche der Datei.
- **Methoden:** Gezählt werden Zeilen mit Rückgabetyp, Name und Parameterliste, auf die kein `;`
  folgt. Konstruktoren haben keinen Rückgabetyp und zählen deshalb nicht mit.
- **System.out.println:** `grep -o` findet jedes Vorkommen, auch mehrere in einer Zeile.
- **Richtlinie (2):** Kommentare, `import`-Zeilen und die Inhalte von Strings werden vorher
  entfernt, damit z. B. das `=` in `"a=b"` nicht mitzählt. `++`, `--` und `->` werden ignoriert,
  Vorzeichen wie in `= -5` ebenfalls. Zusammengesetzte Operatoren wie `==` oder `+=` zählen als
  ein Operator. Jeder Operator, dem davor oder danach das Leerzeichen fehlt, ist ein Verstoß.

### Grenzen

Der Linter arbeitet zeilenweise mit regulären Ausdrücken und versteht kein Java. Mehrzeilige
Blockkommentare erkennt er nur, wenn die Folgezeilen mit `*` beginnen. Generics wie
`List<String>` sind kein Problem, ein Vorzeichen nach `return` (z. B. `return -1;`) würde aber
als Verstoß gezählt.
