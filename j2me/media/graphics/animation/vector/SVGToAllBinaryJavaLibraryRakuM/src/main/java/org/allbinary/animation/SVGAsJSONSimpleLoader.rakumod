# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_SVGAsJSONSimpleLoader;
my $jsf_SVGAsJSONSimpleLoader__instance = Any;

class org::allbinary::animation::SVGAsJSONSimpleLoader is java::lang::Object {
    has $.jf_graphicsStrings is rw = Any;
    has $.jf_shapeTypeFactory is rw = Any;
    has $.jf_KEY_SVG is rw = Any;
    has $.jf_KEY_X1 is rw = Any;
    has $.jf_KEY_Y1 is rw = Any;
    has $.jf_KEY_X2 is rw = Any;
    has $.jf_KEY_Y2 is rw = Any;
    has $.jf_KEY_CX is rw = Any;
    has $.jf_KEY_CY is rw = Any;
    has $.jf_KEY_R is rw = Any;
    has $.jf_KEY_X is rw = Any;
    has $.jf_KEY_Y is rw = Any;
    has $.jf_ERROR_PARSE_SVG_JSON is rw = Any;
    has $.jf_ERROR_MISSING_KEY_PREFIX is rw = Any;
    has $.jf_ERROR_INVALID_NUMBER_PREFIX is rw = Any;
    has $.jf_ERROR_EXPECTED_OBJECT_PREFIX is rw = Any;
    has $.jf_EMPTY_POINTS is rw = Any;
    has $.jf_SHAPE_SEPARATOR is rw = Any;
    has $.jf_CIRCLE_SEGMENTS is rw = 0;

    submethod TWEAK() { $jci_SVGAsJSONSimpleLoader or org::allbinary::animation::SVGAsJSONSimpleLoader.jclinit; }

    method jclinit() {
        return if $jci_SVGAsJSONSimpleLoader;
        $jci_SVGAsJSONSimpleLoader = True;
        $jsf_SVGAsJSONSimpleLoader__instance = JR.c('org::allbinary::animation::SVGAsJSONSimpleLoader').new.jinit_SVGAsJSONSimpleLoader_0();
    }
    method jsget_instance() is rw { $jci_SVGAsJSONSimpleLoader or org::allbinary::animation::SVGAsJSONSimpleLoader.jclinit; $jsf_SVGAsJSONSimpleLoader__instance }

    method initFields_SVGAsJSONSimpleLoader() {
        $!jf_graphicsStrings = JR.c('org::allbinary::graphics::GraphicsStrings').getInstance_0();
        $!jf_shapeTypeFactory = JR.c('org::allbinary::animation::ShapeTypeFactory').getInstance_0();
        $!jf_KEY_SVG = 'svg';
        $!jf_KEY_X1 = 'x1';
        $!jf_KEY_Y1 = 'y1';
        $!jf_KEY_X2 = 'x2';
        $!jf_KEY_Y2 = 'y2';
        $!jf_KEY_CX = 'cx';
        $!jf_KEY_CY = 'cy';
        $!jf_KEY_R = 'r';
        $!jf_KEY_X = JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_X;
        $!jf_KEY_Y = JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_Y;
        $!jf_ERROR_PARSE_SVG_JSON = 'Unable to parse SVG JSON';
        $!jf_ERROR_MISSING_KEY_PREFIX = 'Missing key: ';
        $!jf_ERROR_INVALID_NUMBER_PREFIX = 'Invalid number for key: ';
        $!jf_ERROR_EXPECTED_OBJECT_PREFIX = 'Expected object for: ';
        $!jf_EMPTY_POINTS = JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getTwoDimensionalArrayInstance_0();
        $!jf_SHAPE_SEPARATOR = [1000, 1000,];
        $!jf_CIRCLE_SEGMENTS = 16;
        self;
    }

    method jinit_SVGAsJSONSimpleLoader_0() {
        self.jinit_Object_0();
        self.initFields_SVGAsJSONSimpleLoader();
        self;
    }
    method getInstance_0() {
        $jci_SVGAsJSONSimpleLoader or org::allbinary::animation::SVGAsJSONSimpleLoader.jclinit;
        return $jsf_SVGAsJSONSimpleLoader__instance;
    }
    method load_1($svgAsJson is copy) {
        if ((!($svgAsJson).defined)) {
            return $!jf_EMPTY_POINTS;
        }
        {
            my $root = JR.c('org::json::me::JSONObject').new.jinit_JSONObject_1($svgAsJson);
            my $svgValue = $root.opt_1($!jf_KEY_SVG);
            my $svg = ((!($svgValue).defined) ?? $root !! self.asObject_2($svgValue, $!jf_KEY_SVG));
            my $pointVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $objectArray = $svg.keysAsArray_0();
            my $size = $objectArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $key = $objectArray[$index];
                my $value = $svg.opt_1($key);
                if ($!jf_shapeTypeFactory.jf_KEY_LINE.equals_1($key)) {
                    self.addShapes_3($pointVector, $value, $!jf_shapeTypeFactory.jf_LINE);
                } elsif ($!jf_shapeTypeFactory.equals_1($key)) {
                    self.addShapes_3($pointVector, $value, $!jf_shapeTypeFactory.jf_CIRCLE);
                } elsif (($!jf_shapeTypeFactory.jf_KEY_RECT.equals_1($key) || $!jf_shapeTypeFactory.jf_KEY_RECTANGLE.equals_1($key))) {
                    self.addShapes_3($pointVector, $value, $!jf_shapeTypeFactory.jf_RECTANGLE);
                }
            }
            }
            return self.toPoints_1($pointVector);
            CATCH { default {
                my $jcaughtN70168 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70168, JR.c('org::json::me::JSONException'))) {
                    my $e = $jcaughtN70168;
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_2($!jf_ERROR_PARSE_SVG_JSON, $e));
                } else {
                    JR.throw($jcaughtN70168);
                }
            } }
        }
    }
    method addShapes_3($pointVector is copy, $value is copy, $shapeType is copy) {
        if (JR.instanceOf($value, JR.c('org::json::me::JSONArray'))) {
            my $array = $value;
            my $size = $array.length_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                self.addShape_3($pointVector, $array.opt_1($index), $shapeType);
            }
            }
        } else {
            self.addShape_3($pointVector, $value, $shapeType);
        }
    }
    method addShape_3($pointVector is copy, $value is copy, $shapeType is copy) {
        my $shape = self.asObject_2($value, $shapeType.getName_0());
        if ((JR.same($shapeType, $!jf_shapeTypeFactory.jf_LINE))) {
            self.addLine_2($pointVector, $shape);
        } elsif ((JR.same($shapeType, $!jf_shapeTypeFactory.jf_CIRCLE))) {
            self.addCircle_2($pointVector, $shape);
        } else {
            self.addRectangle_2($pointVector, $shape);
        }
    }
    method addLine_2($pointVector is copy, $line is copy) {
        self.addPoint_3($pointVector, self.readInt_2($line, $!jf_KEY_X1), self.readInt_2($line, $!jf_KEY_Y1));
        self.addPoint_3($pointVector, self.readInt_2($line, $!jf_KEY_X2), self.readInt_2($line, $!jf_KEY_Y2));
        self.addSeparator_1($pointVector);
    }
    method addCircle_2($pointVector is copy, $circle is copy) {
        my $cx = self.readInt_2($circle, $!jf_KEY_CX);
        my $cy = self.readInt_2($circle, $!jf_KEY_CY);
        my $radius = self.readInt_2($circle, $!jf_KEY_R);
        {
            my $index = 0;
            loop (; ($index <= $!jf_CIRCLE_SEGMENTS); JR.inc('INT', $index, 1)) {
            my $angle = JR.ddiv((((JR.c('java::lang::Math').jsget_PI * 2.0e0) * JR.d($index))), JR.d($!jf_CIRCLE_SEGMENTS));
            my $x = JR.d2i(JR.c('java::lang::Math').round_1((JR.d($cx) + ((JR.c('java::lang::Math').cos_1($angle) * JR.d($radius))))));
            my $y = JR.d2i(JR.c('java::lang::Math').round_1((JR.d($cy) + ((JR.c('java::lang::Math').sin_1($angle) * JR.d($radius))))));
            self.addPoint_3($pointVector, $x, $y);
        }
        }
        self.addSeparator_1($pointVector);
    }
    method addRectangle_2($pointVector is copy, $rectangle is copy) {
        my $x = self.readInt_3($rectangle, $!jf_KEY_X, 0);
        my $y = self.readInt_3($rectangle, $!jf_KEY_Y, 0);
        my $width = self.readInt_2($rectangle, $!jf_graphicsStrings.jf_WIDTH);
        my $height = self.readInt_2($rectangle, $!jf_graphicsStrings.jf_HEIGHT);
        self.addPoint_3($pointVector, $x, $y);
        self.addPoint_3($pointVector, JR.i32($x + $width), $y);
        self.addPoint_3($pointVector, JR.i32($x + $width), JR.i32($y + $height));
        self.addPoint_3($pointVector, $x, JR.i32($y + $height));
        self.addPoint_3($pointVector, $x, $y);
        self.addSeparator_1($pointVector);
    }
    method addPoint_3($pointVector is copy, $x is copy, $y is copy) {
        $pointVector.add_1([$x, $y,]);
    }
    method addSeparator_1($pointVector is copy) {
        $pointVector.add_1([$!jf_SHAPE_SEPARATOR[0], $!jf_SHAPE_SEPARATOR[1],]);
    }
    method readInt_2($anyType is copy, $key is copy) {
        my $value = $anyType.get_1($key);
        if ((!($value).defined)) {
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_1((JR.s($!jf_ERROR_MISSING_KEY_PREFIX) ~ JR.s($key))));
        }
        return self.toInt_2($value, $key);
    }
    method readInt_3($anyType is copy, $key is copy, $defaultValue is copy) {
        {
            if ($anyType.has_1($key)) {
                my $value = $anyType.get_1($key);
                return self.toInt_2($value, $key);
            }
            CATCH { default {
                my $jcaughtN74231 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74231, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74231;
            $e.printStackTrace_0();
                } else {
                    JR.throw($jcaughtN74231);
                }
            } }
        }
        return $defaultValue;
    }
    method toInt_2($value is copy, $key is copy) {
        if (JR.instanceOf($value, Numeric)) {
            return JR.d2i(JR.c('java::lang::Math').round_1(($value).doubleValue_0()));
        }
        if (JR.instanceOf($value, Str)) {
            return JR.d2i(JR.c('java::lang::Math').round_1(JR.c('java::lang::Double').parseDouble_1($value)));
        }
        JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_1((JR.s($!jf_ERROR_INVALID_NUMBER_PREFIX) ~ JR.s($key))));
    }
    method asObject_2($value is copy, $name is copy) {
        if (JR.instanceOf($value, JR.c('org::json::me::JSONObject'))) {
            return $value;
        }
        JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_1((JR.s($!jf_ERROR_EXPECTED_OBJECT_PREFIX) ~ JR.s($name))));
    }
    method toPoints_1($pointVector is copy) {
        if (($pointVector.size_0() == 0)) {
            return $!jf_EMPTY_POINTS;
        }
        my $points = JR.newArray2($pointVector.size_0(), 2, 0);
        {
            my $index = 0;
            loop (; ($index < $pointVector.size_0()); JR.inc('INT', $index, 1)) {
            my $point = $pointVector.get_1($index);
            $points[$index] = $point;
        }
        }
        return $points;
    }
    method main_1($args is copy) {
        $jci_SVGAsJSONSimpleLoader or org::allbinary::animation::SVGAsJSONSimpleLoader.jclinit;
        my $svgAsJson = (JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s("\{\"svg\": \{\n") ~ JR.s("    \"rect\": \{\n"))) ~ JR.s("        \"width\": 20,\n"))) ~ JR.s("        \"fill\": \"#008c00\",\n"))) ~ JR.s("        \"height\": 20\n"))) ~ JR.s("    \},\n"))) ~ JR.s("    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"))) ~ JR.s("    \"width\": 20,\n"))) ~ JR.s("    \"height\": 20\n"))) ~ JR.s("\}\}\n"));
        my $points = JR.c('org::allbinary::animation::SVGAsJSONSimpleLoader').getInstance_0().load_1($svgAsJson);
        my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $points.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $size2 = $points[$index].elems;
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                $stringBuilder.appendint_1(JR.d2i($points[$index][$index2]));
                $stringBuilder.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA);
            }
            }
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($stringBuilder.toString_0());
    }
}


JR.register('org::allbinary::animation::SVGAsJSONSimpleLoader', org::allbinary::animation::SVGAsJSONSimpleLoader);

