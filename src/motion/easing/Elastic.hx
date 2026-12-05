package motion.easing;


/**
 * @author Joshua Granick
 * @author Philippe / http://philippe.elsass.me
 * @author Robert Penner / http://www.robertpenner.com/easing_terms_of_use.html
 */
class Elastic {
	
	
	public static var easeIn (default, null):IEasing = new ElasticEaseIn (0.1, 0.4);
	public static var easeInOut (default, null):IEasing = new ElasticEaseInOut (0.1, 0.45);
	public static var easeOut (default, null):IEasing = new ElasticEaseOut (0.1, 0.4);
	

	public static function easeInWith (a:Float, p:Float):IEasing {

		return new ElasticEaseIn (a, p);

	}


	public static function easeInOutWith (a:Float, p:Float):IEasing {

		return new ElasticEaseInOut (a, p);

	}


	public static function easeOutWith (a:Float, p:Float):IEasing {

		return new ElasticEaseOut (a, p);

	}

}


private class ElasticEaseIn implements IEasing {
	
	
	public var a (default, null):Float;
	public var p (default, null):Float;
	
	
	public function new (a:Float, p:Float) {
		
		this.a = a;
		this.p = p;
		
	}
	
	
	public function calculate (k:Float):Float {
		
		if (k == 0) return 0; if (k == 1) return 1;
		var a = this.a;
		var s:Float;
		if (a < 1) { a = 1; s = p / 4; }
		else s = p / (2 * Math.PI) * Math.asin (1 / a);
		return -(a * Math.exp(6.931471805599453 * (k -= 1)) * Math.sin( (k - s) * (2 * Math.PI) / p ));
		
	}
	
	
	public function ease (t:Float, b:Float, c:Float, d:Float):Float {
		
		return b + c * calculate (t / d);
		
	}
	
	
}


private class ElasticEaseInOut implements IEasing {
	
	
	public var a:Float;
	public var p:Float;
	
	
	public function new (a:Float, p:Float) {
		
		this.a = a;
		this.p = p;
		
	}
	
	public function calculate (k:Float):Float {
		
		if (k == 0) {
			return 0;
		}
		if ((k /= 1 / 2) == 2) {
			return 1;
		}
		
		var a = this.a;
		var s:Float;
		if (a < 1) { a = 1; s = p / 4; }
		else s = p / (2 * Math.PI) * Math.asin (1 / a);
		
		if (k < 1) {
			return -0.5 * (a * Math.exp(6.931471805599453 * (k -= 1)) * Math.sin((k - s) * (2 * Math.PI) / p));
		}
		return a * Math.exp(-6.931471805599453 * (k -= 1)) * Math.sin((k - s) * (2 * Math.PI) / p) * 0.5 + 1;
		
	}
	
	
	public function ease (t:Float, b:Float, c:Float, d:Float):Float {
		
		return b + c * calculate (t / d);
		
	}
	
	
}


private class ElasticEaseOut implements IEasing {
	
	
	public var a:Float;
	public var p:Float;
	
	
	public function new (a:Float, p:Float) {
		
		this.a = a;
		this.p = p;
		
	}
	
	
	public function calculate (k:Float):Float {
		
		if (k == 0) return 0; if (k == 1) return 1;
		var a = this.a;
		var s:Float;
		if (a < 1) { a = 1; s = p / 4; }
		else s = p / (2 * Math.PI) * Math.asin (1 / a);
		return (a * Math.exp(-6.931471805599453 * k) * Math.sin((k - s) * (2 * Math.PI) / p ) + 1);
		
	}
	
	
	public function ease (t:Float, b:Float, c:Float, d:Float):Float {
		
		return b + c * calculate (t / d);
		
	}
	
	
}