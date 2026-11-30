# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorTemperatureUtil;
my $jsf_ColorTemperatureUtil__instance = Any;

class org::allbinary::graphics::color::ColorTemperatureUtil is java::lang::Object {
    has $.jf_basicColorFactory is rw = Any;

    submethod TWEAK() { $jci_ColorTemperatureUtil or org::allbinary::graphics::color::ColorTemperatureUtil.jclinit; }

    method jclinit() {
        return if $jci_ColorTemperatureUtil;
        $jci_ColorTemperatureUtil = True;
        $jsf_ColorTemperatureUtil__instance = JR.c('org::allbinary::graphics::color::ColorTemperatureUtil').new.jinit_ColorTemperatureUtil_0();
    }
    method jsget_instance() is rw { $jci_ColorTemperatureUtil or org::allbinary::graphics::color::ColorTemperatureUtil.jclinit; $jsf_ColorTemperatureUtil__instance }

    method initFields_ColorTemperatureUtil() {
        $!jf_basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        self;
    }

    method jinit_ColorTemperatureUtil_0() {
        self.jinit_Object_0();
        self.initFields_ColorTemperatureUtil();
        self;
    }
    method getInstance_0() {
        $jci_ColorTemperatureUtil or org::allbinary::graphics::color::ColorTemperatureUtil.jclinit;
        return $jsf_ColorTemperatureUtil__instance;
    }
    method getBasicColor_1($thirdTemp is copy) {
        my $basicColor = $!jf_basicColorFactory.jf_RED;
        if (($thirdTemp > 3700)) {
            $basicColor = $!jf_basicColorFactory.jf_PURPLE;
        } elsif (($thirdTemp > 3200)) {
            $basicColor = $!jf_basicColorFactory.jf_BLUE;
        } elsif (($thirdTemp > 2700)) {
            $basicColor = $!jf_basicColorFactory.jf_PUCE;
        } elsif (($thirdTemp > 2200)) {
            $basicColor = $!jf_basicColorFactory.jf_WHITE;
        } elsif (($thirdTemp > 1700)) {
            $basicColor = $!jf_basicColorFactory.jf_GREEN;
        } elsif (($thirdTemp > 1200)) {
            $basicColor = $!jf_basicColorFactory.jf_YELLOW;
        } elsif (($thirdTemp > 700)) {
            $basicColor = $!jf_basicColorFactory.jf_ORANGE;
        }
        return $basicColor;
    }
}


JR.register('org::allbinary::graphics::color::ColorTemperatureUtil', org::allbinary::graphics::color::ColorTemperatureUtil);

