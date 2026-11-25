(function () {
	"use strict";

	var selector = 'input[inputmode="numeric"], input[type="number"]';

	function formatValue(value) {
		var digits = String(value).replace(/\D/g, "");
		return digits ? digits.replace(/\B(?=(\d{3})+(?!\d))/g, ".") : "";
	}

	function caretFromDigits(formatted, digitsBefore) {
		if (!digitsBefore) {
			return 0;
		}

		var seen = 0;
		for (var i = 0; i < formatted.length; i += 1) {
			if (/\d/.test(formatted.charAt(i))) {
				seen += 1;
				if (seen === digitsBefore) {
					return i + 1;
				}
			}
		}

		return formatted.length;
	}

	function formatInput(input) {
		var previous = input.value;
		var next = formatValue(previous);

		if (next === previous) {
			return;
		}

		var caret = input.selectionStart;
		var digitsBefore = caret === null ? 0 : previous.slice(0, caret).replace(/\D/g, "").length;

		input.value = next;

		if (caret !== null) {
			var position = caretFromDigits(next, digitsBefore);
			input.setSelectionRange(position, position);
		}
	}

	function shouldSkip(input) {
		return input.name === "nam-xuat-ban";
	}

	function init() {
		var inputs = document.querySelectorAll(selector);

		for (var i = 0; i < inputs.length; i += 1) {
			var input = inputs[i];

			if (shouldSkip(input)) {
				continue;
			}

			if (input.type === "number") {
				input.type = "text";
				input.setAttribute("inputmode", "numeric");
			}

			formatInput(input);
			input.addEventListener("input", function () {
				formatInput(this);
			});
		}
	}

	if (document.readyState === "loading") {
		document.addEventListener("DOMContentLoaded", init);
	} else {
		init();
	}
})();
