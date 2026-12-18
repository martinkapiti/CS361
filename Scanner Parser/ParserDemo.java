public class ParserDemo {

	public static void main(String[] args) {

		// File to parse. The path is relative to the folder the program is run from.
		String file = ("prog2.jay");
		if (args.length > 0) {
			file = args[0];
		}
		TokenStream tStream = new TokenStream(file);

		ConcreteSyntax cSyntax = new ConcreteSyntax(tStream);
		Program p = cSyntax.program();
		System.out.println(p.display());

	}

}