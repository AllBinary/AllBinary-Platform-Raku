# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorUtil;
my $jsf_ColorUtil__instance = Any;

class org::allbinary::graphics::color::ColorUtil is java::lang::Object {

    submethod TWEAK() { $jci_ColorUtil or org::allbinary::graphics::color::ColorUtil.jclinit; }

    method jclinit() {
        return if $jci_ColorUtil;
        $jci_ColorUtil = True;
        $jsf_ColorUtil__instance = JR.c('org::allbinary::graphics::color::ColorUtil').new.jinit_ColorUtil_0();
    }
    method jsget_instance() is rw { $jci_ColorUtil or org::allbinary::graphics::color::ColorUtil.jclinit; $jsf_ColorUtil__instance }

    method initFields_ColorUtil() {
        self;
    }

    method jinit_ColorUtil_0() {
        self.jinit_Object_0();
        self.initFields_ColorUtil();
        self;
    }
    method getInstance_0() {
        $jci_ColorUtil or org::allbinary::graphics::color::ColorUtil.jclinit;
        return $jsf_ColorUtil__instance;
    }
    method isGreyishOrWhiteLike_1($color is copy) {
        if ((((JR.c('java::lang::Math').abs_1(JR.i32($color.getRed_0() - $color.getGreen_0())) > 20) || (JR.c('java::lang::Math').abs_1(JR.i32($color.getRed_0() - $color.getBlue_0())) > 20)) || (JR.c('java::lang::Math').abs_1(JR.i32($color.getGreen_0() - $color.getBlue_0())) > 20))) {
            return False;
        }
        return True;
    }
    method isDark_1($color is copy) {
        if (((($color.getRed_0() < JR.i32(0x77)) && ($color.getRed_0() < JR.i32(0x77))) && ($color.getRed_0() < JR.i32(0x77)))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::graphics::color::ColorUtil', org::allbinary::graphics::color::ColorUtil);

