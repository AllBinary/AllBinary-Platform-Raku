# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorSetUtil;
my $jsf_BasicColorSetUtil__instance = Any;

class org::allbinary::graphics::color::BasicColorSetUtil is java::lang::Object {

    submethod TWEAK() { $jci_BasicColorSetUtil or org::allbinary::graphics::color::BasicColorSetUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicColorSetUtil;
        $jci_BasicColorSetUtil = True;
        $jsf_BasicColorSetUtil__instance = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').new.jinit_BasicColorSetUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicColorSetUtil or org::allbinary::graphics::color::BasicColorSetUtil.jclinit; $jsf_BasicColorSetUtil__instance }

    method initFields_BasicColorSetUtil() {
        self;
    }
    method getInstance_0() {
        $jci_BasicColorSetUtil or org::allbinary::graphics::color::BasicColorSetUtil.jclinit;
        return $jsf_BasicColorSetUtil__instance;
    }
    method jinit_BasicColorSetUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicColorSetUtil();
        self;
    }
    method setBasicColorP_2($graphics is copy, $basicColor is copy) {
        $graphics.setColor_1($basicColor.intValue_0());
    }
    method setBasicColorP3_3($graphics is copy, $basicColor is copy, $value is copy) {
        $graphics.setColor_1($value);
    }
}


JR.register('org::allbinary::graphics::color::BasicColorSetUtil', org::allbinary::graphics::color::BasicColorSetUtil);

