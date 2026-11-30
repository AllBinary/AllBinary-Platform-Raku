# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_BasicGravityConstantVelocityMovement;

class org::allbinary::physics::movement::BasicGravityConstantVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_gravityUtil is rw = Any;

    submethod TWEAK() { $jci_BasicGravityConstantVelocityMovement or org::allbinary::physics::movement::BasicGravityConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_BasicGravityConstantVelocityMovement;
        $jci_BasicGravityConstantVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_BasicGravityConstantVelocityMovement() {
        $!jf_gravityUtil = JR.c('org::allbinary::game::physics::acceleration::GravityUtil').getInstance_0();
        self;
    }
    method jinit_BasicGravityConstantVelocityMovement_1($speedBasicDecimal is copy) {
        self.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, JR.c('org::allbinary::game::physics::velocity::VelocityProperties').new.jinit_VelocityProperties_2(JR.i32($speedBasicDecimal.getUnscaled_0()), JR.i32($speedBasicDecimal.getUnscaled_0())));
        self.initFields_BasicGravityConstantVelocityMovement();
        self;
    }
    method process_1($layer is copy) {
        self.org::allbinary::physics::movement::BasicConstantVelocityMovement::process_1($layer);
        $!jf_gravityUtil.process_2(self.getVelocityProperties_0(), $!jf_gravityUtil.jf_GAME_GRAVITY_VELOCITY);
    }
}


JR.register('org::allbinary::physics::movement::BasicGravityConstantVelocityMovement', org::allbinary::physics::movement::BasicGravityConstantVelocityMovement);

