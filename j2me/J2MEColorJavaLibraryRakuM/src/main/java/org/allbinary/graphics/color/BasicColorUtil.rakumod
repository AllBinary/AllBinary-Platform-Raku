# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorUtil;
my $jsf_BasicColorUtil__instance = Any;

class org::allbinary::graphics::color::BasicColorUtil is java::lang::Object {
    has $.jf_ZERO_ARRAY is rw = Any;
    has $.jf_ALPHA is rw = 0;
    has $.jf_isAlpha is rw = False;
    has $.jf_ffOpaque is rw = False;

    submethod TWEAK() { $jci_BasicColorUtil or org::allbinary::graphics::color::BasicColorUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicColorUtil;
        $jci_BasicColorUtil = True;
        $jsf_BasicColorUtil__instance = JR.c('org::allbinary::graphics::color::BasicColorUtil').new.jinit_BasicColorUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicColorUtil or org::allbinary::graphics::color::BasicColorUtil.jclinit; $jsf_BasicColorUtil__instance }

    method initFields_BasicColorUtil() {
        $!jf_ZERO_ARRAY = JR.newArray(0, Any);
        $!jf_ALPHA = JR.i32(0xFF000000);
        $!jf_isAlpha = True;
        $!jf_ffOpaque = True;
        self;
    }

    method jinit_BasicColorUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicColorUtil();
        self;
    }
    method getInstance_0() {
        $jci_BasicColorUtil or org::allbinary::graphics::color::BasicColorUtil.jclinit;
        return $jsf_BasicColorUtil__instance;
    }
    method getRGB_3($red is copy, $green is copy, $blue is copy) {
        my $value = 0;
        if ($!jf_isAlpha) {
            if ($!jf_ffOpaque) {
                $value = $!jf_ALPHA;
            }
        }
        $value = ((JR.shl($red, 16)) +| $value);
        $value = ((JR.shl($green, 8)) +| $value);
        $value = ($blue +| $value);
        return $value;
    }
    method getARGB_4($alphaValue is copy, $r is copy, $g is copy, $b is copy) {
        return JR.i32(JR.i32(JR.i32((((JR.shl($alphaValue, 24)) +& $!jf_ALPHA)) + (((JR.shl($r, 16)) +& JR.i32(0x00FF0000)))) + (((JR.shl($g, 8)) +& JR.i32(0x0000FF00)))) + (($b +& JR.i32(0x000000FF))));
    }
    method get_2($alphaValue is copy, $color is copy) {
        return JR.i32((((JR.shl($alphaValue, 24)) +& $!jf_ALPHA)) + $color);
    }
    method invert_1($color is copy) {
        return ((JR.i32(JR.i32(0xFFFFFF) - $color)) +| $!jf_ALPHA);
    }
}


JR.register('org::allbinary::graphics::color::BasicColorUtil', org::allbinary::graphics::color::BasicColorUtil);

