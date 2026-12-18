
/**
 * @author scharffc
 * 
 */
public class ScannerDemo {

	// File to scan. The path is relative to the folder the program is run from.
	private static String file1 = "prog1.jay";
	private static int counter = 1;

	public static void main(String args[]) {
		if (args.length > 0) {
			file1 = args[0];
		}

		TokenStream ts = new TokenStream(file1);
		System.out.println(file1);
		while (!ts.isEndofFile()) {
			Token tk = ts.nextToken();
			// When the end of the file is reached the scanner returns an
			// empty token. It is not a real token so it is not printed.
			if (!tk.getValue().isEmpty()) {
				System.out.println("Token " + counter++ + " - Type: " + tk.getType() + " - Value: " + tk.getValue());
			}
		}
	}
}