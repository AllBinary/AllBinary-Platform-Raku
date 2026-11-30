# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_J2SEMath;
my $jsf_J2SEMath__instance = Any;

class org::allbinary::logic::math::J2SEMath is java::lang::Object {

    submethod TWEAK() { $jci_J2SEMath or org::allbinary::logic::math::J2SEMath.jclinit; }

    method jclinit() {
        return if $jci_J2SEMath;
        $jci_J2SEMath = True;
        $jsf_J2SEMath__instance = JR.c('org::allbinary::logic::math::J2SEMath').new.jinit_J2SEMath_0();
    }
    method jsget_instance() is rw { $jci_J2SEMath or org::allbinary::logic::math::J2SEMath.jclinit; $jsf_J2SEMath__instance }

    method initFields_J2SEMath() {
        self;
    }

    method jinit_J2SEMath_0() {
        self.jinit_Object_0();
        self.initFields_J2SEMath();
        self;
    }
    method getInstance_0() {
        $jci_J2SEMath or org::allbinary::logic::math::J2SEMath.jclinit;
        return $jsf_J2SEMath__instance;
    }
    method round_1($value is copy) {
        return JR.c('java::lang::Math').round_1($value);
    }
    method abs_1($value is copy) {
        return ((($value < 0.0e0)) ?? (-$value) !! $value);
    }
    method absdouble_1($value is copy) {
        return ((($value < 0.0e0)) ?? (-$value) !! $value);
    }
}


JR.register('org::allbinary::logic::math::J2SEMath', org::allbinary::logic::math::J2SEMath);

