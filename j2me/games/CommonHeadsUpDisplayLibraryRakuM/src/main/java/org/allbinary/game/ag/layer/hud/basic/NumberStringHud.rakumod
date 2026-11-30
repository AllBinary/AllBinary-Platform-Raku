# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
need org::allbinary::graphics::paint::PaintableInterface;
my $jci_NumberStringHud;

class org::allbinary::game::ag::layer::hud::basic::NumberStringHud is org::allbinary::game::graphics::hud::BasicHud does org::allbinary::graphics::paint::PaintableInterface {
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_prependString is rw = Any;
    has $.jf_PREPEND_STRING is rw = Any;
    has $.jf_value is rw = 0;
    has $.jf_max is rw = 0;
    has $.jf_offset is rw = 0;
    has $.jf_valueString is rw = Any;
    has $.jf_valueTotalDigits is rw = 0;

    submethod TWEAK() { $jci_NumberStringHud or org::allbinary::game::ag::layer::hud::basic::NumberStringHud.jclinit; }

    method jclinit() {
        return if $jci_NumberStringHud;
        $jci_NumberStringHud = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_NumberStringHud() {
        self;
    }
    method jinit_NumberStringHud_6($prependString is copy, $max is copy, $location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy) {
        self.jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        self.initFields_NumberStringHud();
        $!jf_prependString = $prependString;
        $!jf_PREPEND_STRING = $prependString.toCharArray_0();
        $!jf_valueString = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0().jf_NUMBER_CHAR_ARRAYS[0];
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(JR.i32($max + 1));
        $!jf_max = $max;
        $!jf_value = 0;
        if (($direction == 0)) {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_1(JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_DIRECTION_EXCEPTION));
        }
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_offset = JR.i32($font.stringWidth_1($!jf_prependString) + JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font));
        self.org::allbinary::game::graphics::hud::BasicHud::updateMeasurement_1($graphics);
    }
    method get_0() {
        return $!jf_value;
    }
    method add_1($value is copy) {
        self.set_1(JR.i32($!jf_value + $value));
    }
    method set_1($value is copy) {
        $!jf_value = $value;
        if (($!jf_value > $!jf_max)) {
            $!jf_value = 0;
        }
        $!jf_valueString = $!jf_primitiveLongUtil.getCharArray_1($!jf_value);
        $!jf_valueTotalDigits = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
    }
    method reduce_1($value is copy) {
        self.set_1(JR.i32($!jf_value - $value));
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintDX_8($graphics, $!jf_PREPEND_STRING, 0, $!jf_PREPEND_STRING.elems, $!jf_valueString, 0, $!jf_valueTotalDigits, $!jf_offset);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        my $charArray = $!jf_PREPEND_STRING;
        my $len = $!jf_PREPEND_STRING.elems;
        my $charArray2 = $!jf_valueString;
        my $len2 = $!jf_valueTotalDigits;
        self.jf_basicSetColorUtil.setBasicColorP_2($graphics, self.getBasicColorP_0());
        $graphics.drawChars_6($charArray, 0, $len, $x, $y, 0);
        $graphics.drawChars_6($charArray2, 0, $len2, JR.i32($x - $!jf_offset), $y, 0);
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::NumberStringHud', org::allbinary::game::ag::layer::hud::basic::NumberStringHud);

