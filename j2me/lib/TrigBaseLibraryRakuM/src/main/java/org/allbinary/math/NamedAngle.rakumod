# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::math::Angle;
my $jci_NamedAngle;

class org::allbinary::math::NamedAngle is org::allbinary::math::Angle {
    has $.jf_name is rw = Any;

    submethod TWEAK() { $jci_NamedAngle or org::allbinary::math::NamedAngle.jclinit; }

    method jclinit() {
        return if $jci_NamedAngle;
        $jci_NamedAngle = True;
        org::allbinary::math::Angle.jclinit;
    }

    method initFields_NamedAngle() {
        self;
    }
    method jinit_NamedAngle_2($angle is copy, $name is copy) {
        self.jinit_Angle_1($angle);
        self.initFields_NamedAngle();
        $!jf_name = $name;
        self;
    }
}


JR.register('org::allbinary::math::NamedAngle', org::allbinary::math::NamedAngle);

