# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_NoBasicConstantVelocityMovement;

class org::allbinary::physics::movement::NoBasicConstantVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {

    submethod TWEAK() { $jci_NoBasicConstantVelocityMovement or org::allbinary::physics::movement::NoBasicConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_NoBasicConstantVelocityMovement;
        $jci_NoBasicConstantVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_NoBasicConstantVelocityMovement() {
        self;
    }
    method jinit_NoBasicConstantVelocityMovement_0() {
        self.jinit_BasicConstantVelocityMovement_2(JR.c('org::allbinary::logic::math::BasicDecimal').jsget_ZERO_BIGDECIMAL, JR.c('org::allbinary::game::physics::velocity::BasicVelocityProperties').new.jinit_BasicVelocityProperties_0());
        self.initFields_NoBasicConstantVelocityMovement();
        self;
    }
    method process_1($layer is copy) {
    }
}


JR.register('org::allbinary::physics::movement::NoBasicConstantVelocityMovement', org::allbinary::physics::movement::NoBasicConstantVelocityMovement);

