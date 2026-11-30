# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_Angle;

class org::allbinary::math::Angle is java::lang::Object {
    has $.jf_value is rw = 0;

    submethod TWEAK() { $jci_Angle or org::allbinary::math::Angle.jclinit; }

    method jclinit() {
        return if $jci_Angle;
        $jci_Angle = True;
    }

    method initFields_Angle() {
        self;
    }
    method jinit_Angle_1($angle is copy) {
        self.jinit_Object_0();
        self.initFields_Angle();
        $!jf_value = $angle;
        self;
    }
    method getValue_0() {
        return $!jf_value;
    }
}


JR.register('org::allbinary::math::Angle', org::allbinary::math::Angle);

