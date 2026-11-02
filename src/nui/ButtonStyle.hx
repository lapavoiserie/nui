package nui;

/**
	How much a `Button` should stand out, as the wire spells it.

	`nui.Presentation` held these as five string constants, and a backend's
	`style` field was a `Null<String>` compared against them one by one -- so a
	button could be given `"plan"` and nothing, anywhere, would say so. The
	words are a closed set, and a closed set is a type.

	## An `enum abstract`, like `nui.Scale`

	Five named values a `switch` can be exhaustive over, written unqualified
	where a `ButtonStyle` is expected (`style = Plain`). Underneath, the value IS
	the word the wire carries, so describing a button is a cast and not a
	five-armed conversion, and `<Button style="plain"/>` in markup is the same
	word -- checked against these five while compiling, since the declaration
	says the type.

	## What a node said

	`@:from` normalises rather than refuses, which is the right answer for a
	value arriving from elsewhere: any case is read, and a word none of the five
	is `Primary`, which is also what no word means -- a backend without the
	style draws its ordinary button. Nothing said stays nothing said.
**/
enum abstract ButtonStyle(String) to String {
	/** The one act its screen is for: prominent, in the accent. **/
	var Primary = "primary";

	/**
		Beside the primary one -- « Annuler », « Plus tard » : on the surface
		with a hairline, so the accent stays with the one act the screen is for.
	**/
	var Secondary = "secondary";

	/** Without chrome, for the secondary acts of a row. **/
	var Plain = "plain";

	/**
		For an act that destroys something, in the danger colour -- and asked
		for only after a confirmation, which is the application's to put up.
	**/
	var Danger = "danger";

	/**
		A round mark that ticks a thing off; the button's `checked` says
		whether it is ticked, and its label is spoken rather than shown.
	**/
	var Check = "check";

	/**
		What a node said, normalised : any case, and a word that is none of
		the five is `Primary`. Null stays null -- no word was said.
	**/
	@:from public static function said(v:Null<String>):ButtonStyle {
		if (v == null) return null;
		var word:ButtonStyle = cast v.toLowerCase();
		return switch (word) {
			case Primary | Secondary | Plain | Danger | Check: word;
			case _: Primary;
		}
	}

	public inline function toString():String
		return this;
}
