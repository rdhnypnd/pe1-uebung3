public class NumberCalculator {

    private int number1;
    private int number2;

    public NumberCalculator(int a, int b) {
        number1 = a;
        number2 = b; // (2) Leerzeichen um = ergänzt
    }

    public static void main(String[] args) { // (3) öffnende Klammer in die Zeile des Methodenkopfs gezogen
        int a = 5; // (2) Leerzeichen um = ergänzt
        int b = 10; // (1) B in b umbenannt
        int sumOfNumbers = a + b; // (1) sumofNumbers -> sumOfNumbers, B -> b; (2) Leerzeichen um = ergänzt
        System.out.println("Summe: " + sumOfNumbers); // (1) Variablenname angepasst

        NumberCalculator calculator = new NumberCalculator(15, 20);
        calculator.calculateSum();
    }

    public void calculateSum() { // (3) öffnende Klammer in die Zeile des Methodenkopfs gezogen
        int result = number1 + number2; // (2) Leerzeichen um = ergänzt
        System.out.println("Result: " + result); // (2) Leerzeichen um + ergänzt
    }

}
