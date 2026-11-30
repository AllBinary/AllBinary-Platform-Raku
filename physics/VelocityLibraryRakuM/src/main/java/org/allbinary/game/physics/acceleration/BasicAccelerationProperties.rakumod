# Generated Code Do Not Modify
# package org.allbinary.game.physics.acceleration
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicAccelerationProperties;

class org::allbinary::game::physics::acceleration::BasicAccelerationProperties is java::lang::Object {
    has $.jf_forward is rw = 0;
    has $.jf_reverse is rw = 0;

    submethod TWEAK() { $jci_BasicAccelerationProperties or org::allbinary::game::physics::acceleration::BasicAccelerationProperties.jclinit; }

    method jclinit() {
        return if $jci_BasicAccelerationProperties;
        $jci_BasicAccelerationProperties = True;
    }

    method initFields_BasicAccelerationProperties() {
        self;
    }
    method jinit_BasicAccelerationProperties_2($forward is copy, $reverse is copy) {
        self.jinit_Object_0();
        self.initFields_BasicAccelerationProperties();
        self.setForward_1($forward);
        self.setReverse_1($reverse);
        self;
    }
    method setReverse_1($reverse is copy) {
        $!jf_reverse = $reverse;
    }
    method getReverse_0() {
        return $!jf_reverse;
    }
    method setForward_1($forward is copy) {
        $!jf_forward = $forward;
    }
    method getForward_0() {
        return $!jf_forward;
    }
}


JR.register('org::allbinary::game::physics::acceleration::BasicAccelerationProperties', org::allbinary::game::physics::acceleration::BasicAccelerationProperties);

