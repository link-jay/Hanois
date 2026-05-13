public class hanoi {
    static void hanoi(char source, char target, char mid, int layers) {
	if (layers == 1) {
	    System.out.printf("move %c to %c.\n", source, target);
	} else {
	    hanoi(source, mid, target, layers - 1);
	    System.out.printf("move %c to %c.\n", source, target);
	    hanoi(mid, target, source, layers - 1);
	}
    }

    public static void main(String[] args) {
	hanoi('A', 'C', 'B', 5);
    }
}
