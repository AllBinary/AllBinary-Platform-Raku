# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColor;

class org::allbinary::graphics::color::BasicColor is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_value is rw = 0;
    has $.jf_redComponent is rw = 0e0;
    has $.jf_greenComponent is rw = 0e0;
    has $.jf_blueComponent is rw = 0e0;
    has $.jf_alphaComponent is rw = 0e0;
    has $.jf_red is rw = 0;
    has $.jf_green is rw = 0;
    has $.jf_blue is rw = 0;
    has $.jf_alpha is rw = 0;

    submethod TWEAK() { $jci_BasicColor or org::allbinary::graphics::color::BasicColor.jclinit; }

    method jclinit() {
        return if $jci_BasicColor;
        $jci_BasicColor = True;
    }

    method initFields_BasicColor() {
        self;
    }
    method jinit_BasicColor_3($alphaValue is copy, $value is copy, $name is copy) {
        self.jinit_Object_0();
        self.initFields_BasicColor();
        $!jf_name = $name;
        my $tempValue = 0;
        my $basicColorUtil = JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0();
        if ($basicColorUtil.jf_isAlpha) {
            if ($basicColorUtil.jf_ffOpaque) {
                $tempValue = ($alphaValue +| $value);
            } else {
                $tempValue = (JR.i32(0x00000000) +| $value);
            }
        } else {
            $tempValue = $value;
        }
        my $alphaInt = (((JR.shr($tempValue, 24)) +& 255));
        $!jf_alpha = JR.i16($alphaInt);
        $!jf_alphaComponent = JR.f32(JR.ddiv((JR.f32($alphaInt)), 255.0e0));
        my $redInt = (((JR.shr($tempValue, 16)) +& 255));
        $!jf_red = JR.i16($redInt);
        $!jf_redComponent = JR.f32(JR.ddiv((JR.f32($redInt)), 255.0e0));
        my $greenInt = (((JR.shr($tempValue, 8)) +& 255));
        $!jf_green = JR.i16($greenInt);
        $!jf_greenComponent = JR.f32(JR.ddiv((JR.f32($greenInt)), 255.0e0));
        my $blueInt = ((($tempValue) +& 255));
        $!jf_blue = JR.i16($blueInt);
        $!jf_blueComponent = JR.f32(JR.ddiv((JR.f32($blueInt)), 255.0e0));
        $!jf_value = $tempValue;
        self;
    }
    method intValue_0() {
        return $!jf_value;
    }
    method toInt_0() {
        return $!jf_value;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('BasicColor: ');
        $stringBuffer.append_1('Alpha: ');
        $stringBuffer.appendshort_1($!jf_alpha);
        $stringBuffer.append_1(' Red: ');
        $stringBuffer.appendshort_1($!jf_red);
        $stringBuffer.append_1(' Green: ');
        $stringBuffer.appendshort_1($!jf_green);
        $stringBuffer.append_1(' Blue: ');
        $stringBuffer.appendshort_1($!jf_blue);
        $stringBuffer.append_1(' Value: ');
        $stringBuffer.appendint_1($!jf_value);
        return $stringBuffer.toString_0();
    }
    method getName_0() {
        return $!jf_name;
    }
    method getRedComponent_0() {
        return $!jf_redComponent;
    }
    method getGreenComponent_0() {
        return $!jf_greenComponent;
    }
    method getBlueComponent_0() {
        return $!jf_blueComponent;
    }
    method getAlphaComponent_0() {
        return $!jf_alphaComponent;
    }
}


JR.register('org::allbinary::graphics::color::BasicColor', org::allbinary::graphics::color::BasicColor);

