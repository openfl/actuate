package;


import motion.easing.*;


/**
 * Checks every easing in motion.easing for consistency:
 *
 * - calculate(0) == 0 and calculate(1) == 1
 * - calling calculate() or ease() never changes later results
 * - ease(t, 0, 1, 1) == calculate(t)
 * - ease(t, b, c, d) == b + c * calculate(t / d)
 *
 * Run from the test directory: haxe easing.hxml
 */
class EasingTest {


	static inline var EPSILON = 1e-9;


	static function main ():Void {

		var easings:Array<{ name:String, ease:IEasing }> = [
			{ name: "Linear.easeNone", ease: Linear.easeNone },
			{ name: "Quad.easeIn", ease: Quad.easeIn },
			{ name: "Quad.easeOut", ease: Quad.easeOut },
			{ name: "Quad.easeInOut", ease: Quad.easeInOut },
			{ name: "Cubic.easeIn", ease: Cubic.easeIn },
			{ name: "Cubic.easeOut", ease: Cubic.easeOut },
			{ name: "Cubic.easeInOut", ease: Cubic.easeInOut },
			{ name: "Quart.easeIn", ease: Quart.easeIn },
			{ name: "Quart.easeOut", ease: Quart.easeOut },
			{ name: "Quart.easeInOut", ease: Quart.easeInOut },
			{ name: "Quint.easeIn", ease: Quint.easeIn },
			{ name: "Quint.easeOut", ease: Quint.easeOut },
			{ name: "Quint.easeInOut", ease: Quint.easeInOut },
			{ name: "Sine.easeIn", ease: Sine.easeIn },
			{ name: "Sine.easeOut", ease: Sine.easeOut },
			{ name: "Sine.easeInOut", ease: Sine.easeInOut },
			{ name: "Expo.easeIn", ease: Expo.easeIn },
			{ name: "Expo.easeOut", ease: Expo.easeOut },
			{ name: "Expo.easeInOut", ease: Expo.easeInOut },
			{ name: "Back.easeIn", ease: Back.easeIn },
			{ name: "Back.easeOut", ease: Back.easeOut },
			{ name: "Back.easeInOut", ease: Back.easeInOut },
			{ name: "Back.easeInWith(2.5)", ease: Back.easeInWith (2.5) },
			{ name: "Back.easeOutWith(2.5)", ease: Back.easeOutWith (2.5) },
			{ name: "Back.easeInOutWith(2.5)", ease: Back.easeInOutWith (2.5) },
			{ name: "Elastic.easeIn", ease: Elastic.easeIn },
			{ name: "Elastic.easeOut", ease: Elastic.easeOut },
			{ name: "Elastic.easeInOut", ease: Elastic.easeInOut },
			{ name: "Elastic.easeInWith(1.5, 0.3)", ease: Elastic.easeInWith (1.5, 0.3) },
			{ name: "Elastic.easeOutWith(1.5, 0.3)", ease: Elastic.easeOutWith (1.5, 0.3) },
			{ name: "Elastic.easeInOutWith(1.5, 0.3)", ease: Elastic.easeInOutWith (1.5, 0.3) },
			{ name: "Bounce.easeIn", ease: Bounce.easeIn },
			{ name: "Bounce.easeOut", ease: Bounce.easeOut },
			{ name: "Bounce.easeInOut", ease: Bounce.easeInOut }
		];

		var failures = 0;

		for (entry in easings) {

			var problems = check (entry.ease);

			if (problems.length == 0) {

				Sys.println ("ok    " + entry.name);

			} else {

				failures++;
				Sys.println ("FAIL  " + entry.name);
				for (problem in problems) Sys.println ("        " + problem);

			}

		}

		Sys.println ("");
		Sys.println (failures == 0 ? "All " + easings.length + " easings passed" : failures + " of " + easings.length + " easings failed");
		Sys.exit (failures == 0 ? 0 : 1);

	}


	static function check (easing:IEasing):Array<String> {

		var problems = [];
		var steps = 100;

		// The curve before anything else has been asked of the easing
		var first = [ for (i in 0...steps + 1) easing.calculate (i / steps) ];

		var start = easing.calculate (0);
		var end = easing.calculate (1);
		if (Math.abs (start) > EPSILON) problems.push ("calculate(0) = " + start);
		if (Math.abs (end - 1) > EPSILON) problems.push ("calculate(1) = " + end);

		var worst = 0.0;
		for (i in 0...steps + 1) {
			var t = i / steps;
			worst = Math.max (worst, Math.abs (easing.ease (t, 0, 1, 1) - first[i]));
		}
		if (worst > EPSILON) problems.push ("ease(t, 0, 1, 1) differs from calculate(t) by up to " + worst);

		worst = 0.0;
		for (i in 0...steps + 1) {
			var t = 2 * i / steps;
			worst = Math.max (worst, Math.abs (easing.ease (t, 10, 20, 2) - (10 + 20 * first[i])));
		}
		if (worst > EPSILON) problems.push ("ease(t, 10, 20, 2) differs from 10 + 20 * calculate(t / 2) by up to " + worst);

		// Large and negative changes must not leave anything behind either
		for (i in 0...steps + 1) {
			easing.ease (i / steps, -50, 300, 1);
			easing.ease (i / steps, 50, -300, 1);
		}

		worst = 0.0;
		for (i in 0...steps + 1) {
			worst = Math.max (worst, Math.abs (easing.calculate (i / steps) - first[i]));
		}
		if (worst > EPSILON) problems.push ("calculate(t) changed after earlier calls, by up to " + worst);

		worst = 0.0;
		for (i in 0...steps + 1) {
			var t = i / steps;
			worst = Math.max (worst, Math.abs (easing.ease (t, 0, 1, 1) - easing.ease (t, 0, 1, 1)));
		}
		if (worst > EPSILON) problems.push ("ease(t, b, c, d) changes between repeated calls, by up to " + worst);

		return problems;

	}


}
