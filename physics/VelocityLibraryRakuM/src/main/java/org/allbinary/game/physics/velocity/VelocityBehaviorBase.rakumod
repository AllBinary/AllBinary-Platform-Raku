# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
my $jci_VelocityBehaviorBase;

class org::allbinary::game::physics::velocity::VelocityBehaviorBase is java::lang::Object {

    submethod TWEAK() { $jci_VelocityBehaviorBase or org::allbinary::game::physics::velocity::VelocityBehaviorBase.jclinit; }

    method jclinit() {
        return if $jci_VelocityBehaviorBase;
        $jci_VelocityBehaviorBase = True;
    }

    method initFields_VelocityBehaviorBase() {
        self;
    }

    method jinit_VelocityBehaviorBase_0() {
        self.jinit_Object_0();
        self.initFields_VelocityBehaviorBase();
        self;
    }
    method reduce_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
    }
    method reduceX_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
    }
    method reduceY_3($velocityProperties is copy, $nominator is copy, $denominator is copy) {
    }
}


JR.register('org::allbinary::game::physics::velocity::VelocityBehaviorBase', org::allbinary::game::physics::velocity::VelocityBehaviorBase);

