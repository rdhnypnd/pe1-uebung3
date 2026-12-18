#!/usr/bin/env bash
#
# Einfacher Linter für Java-Dateien.
# Aufruf: ./linter/lint.sh <Datei.java>

if [ "$#" -ne 1 ]; then
    echo "Aufruf: $0 <Datei.java>" >&2
    exit 1
fi

file="$1"

if [ ! -f "$file" ]; then
    echo "Fehler: Datei '$file' nicht gefunden." >&2
    exit 1
fi

# (I) Anzahl der Zeilen
lines=$(wc -l < "$file")

# (II) Anzahl der Methoden
# Eine Methode hat optionale Modifier, einen Rückgabetyp, einen Namen und eine
# Parameterliste. Nach der Parameterliste folgt "{" oder das Zeilenende, aber
# kein ";" (das wäre ein Aufruf oder eine Deklaration ohne Rumpf).
# Konstruktoren haben keinen Rückgabetyp und werden deshalb aussortiert.
modifiers='(public|private|protected|static|final|abstract|synchronized)'
methods=$(grep -E "^[[:space:]]*($modifiers[[:space:]]+)*[A-Za-z_][A-Za-z0-9_<>,.]*(\[\])*[[:space:]]+[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\(([^)]*|[^)]*\)[^;{]*(\{.*)?)$" "$file" \
    | grep -vE "^[[:space:]]*($modifiers[[:space:]]+)+[A-Za-z_][A-Za-z0-9_]*[[:space:]]*\(" \
    | grep -vE "^[[:space:]]*(return|new|else|throw)[[:space:]]" \
    | wc -l)

# (III) Vorkommen von System.out.println
printlns=$(grep -o 'System\.out\.println' "$file" | wc -l)

# (IV) Verstöße gegen Richtlinie (2): Leerzeichen um =, +, -, *, /
# Vor dem Zählen wird alles entfernt, was kein Operator ist:
#   - import-Zeilen (z.B. java.util.*) und Kommentare
#   - Inhalte von Strings und Zeichen-Literalen
#   - ++, -- und -> (keine der fünf Operationen)
#   - Vorzeichen wie in "= -5" oder "(-x)"
# Zusammengesetzte Operatoren (==, !=, <=, >=, +=, -=, *=, /=) zählen als ein Operator.
violations=$(grep -vE '^[[:space:]]*(import|package)[[:space:]]|^[[:space:]]*(/\*|\*)' "$file" \
    | sed -E \
        -e 's/"([^"\\]|\\.)*"/""/g' \
        -e "s/'([^'\\\\]|\\\\.)'/''/g" \
        -e 's://.*$::' \
        -e 's:/\*.*\*/::g' \
        -e 's/\+\+|--|->//g' \
        -e 's/(==|!=|<=|>=|\+=|-=|\*=|\/=)/=/g' \
        -e 's/(^|[=(,+*\/-])([[:space:]]*)-([A-Za-z0-9_(])/\1\2\3/g' \
    | grep -oE '[^[:space:]][=+*/-]|[=+*/-][^[:space:]]' \
    | wc -l)

echo "Zeilen: $lines"
echo "Methoden: $methods"
echo "System.out.println Vorkommen: $printlns"
echo "Verstöße gegen Formatierungsrichtlinie (2): $violations"
