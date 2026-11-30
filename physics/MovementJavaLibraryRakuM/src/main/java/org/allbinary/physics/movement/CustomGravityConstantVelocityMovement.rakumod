# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_CustomGravityConstantVelocityMovement;

class org::allbinary::physics::movement::CustomGravityConstantVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_customGravity is rw = 0;
    has $.jf_gravityUtil is rw = Any;

    submethod TWEAK() { $jci_CustomGravityConstantVelocityMovement or org::allbinary::physics::movement::CustomGravityConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_CustomGravityConstantVelocityMovement;
        $jci_CustomGravityConstantVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_CustomGravityConstantVelocityMovement() {
        $!jf_gravityUtil = JR.c('org::allbinary::game::physics::acceleration::GravityUtil').getInstance_0();
        self;
    }
    method jinit_CustomGravityConstantVelocityMovement_2($speedBasicDecimal is copy, $customGravity is copy) {
        self.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, JR.c('org::allbinary::game::physics::velocity::VelocityProperties').new.jinit_VelocityProperties_2(JR.i32($speedBasicDecimal.getUnscaled_0()), JR.i32($speedBasicDecimal.getUnscaled_0())));
        self.initFields_CustomGravityConstantVelocityMovement();
        $!jf_customGravity = $customGravity;
        self;
    }
    method process_1($layer is copy) {
        self.org::allbinary::physics::movement::BasicConstantVelocityMovement::process_1($layer);
        $!jf_gravityUtil.process_2(self.getVelocityProperties_0(), $!jf_customGravity);
        my $velocityProperties = self.getVelocityProperties_0();
        $velocityProperties.limitMaxYForwardVelocity_0();
    }
}


JR.register('org::allbinary::physics::movement::CustomGravityConstantVelocityMovement', org::allbinary::physics::movement::CustomGravityConstantVelocityMovement);

