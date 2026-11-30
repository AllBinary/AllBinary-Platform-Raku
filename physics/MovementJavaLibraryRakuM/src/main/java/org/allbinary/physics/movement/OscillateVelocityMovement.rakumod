# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_OscillateVelocityMovement;

class org::allbinary::physics::movement::OscillateVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_oscillateMin is rw = 0;
    has $.jf_oscillateMax is rw = 0;
    has $.jf_oscillate is rw = 0;
    has $.jf_oscillatePositive is rw = False;

    submethod TWEAK() { $jci_OscillateVelocityMovement or org::allbinary::physics::movement::OscillateVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_OscillateVelocityMovement;
        $jci_OscillateVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_OscillateVelocityMovement() {
        self;
    }
    method jinit_OscillateVelocityMovement_3($speedBasicDecimal is copy, $oscillateMin is copy, $oscillateMax is copy) {
        self.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, JR.c('org::allbinary::game::physics::velocity::VelocityProperties').new.jinit_VelocityProperties_2(JR.i32($speedBasicDecimal.getUnscaled_0()), JR.i32($speedBasicDecimal.getUnscaled_0())));
        self.initFields_OscillateVelocityMovement();
        $!jf_oscillateMin = $oscillateMin;
        $!jf_oscillateMax = $oscillateMax;
        self;
    }
    method process_1($layer is copy) {
        self.org::allbinary::physics::movement::BasicConstantVelocityMovement::process_1($layer);
        if (($!jf_oscillate < $!jf_oscillateMin)) {
            $!jf_oscillatePositive = True;
        } elsif (($!jf_oscillate > $!jf_oscillateMax)) {
            $!jf_oscillatePositive = False;
        }
        if ($!jf_oscillatePositive) {
            JR.inc('INT', $!jf_oscillate, 1);
            self.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addint_1(2000);
        } else {
            JR.inc('INT', $!jf_oscillate, -1);
            self.getVelocityProperties_0().getVelocityXBasicDecimalP_0().subtractint_1(2000);
        }
    }
}


JR.register('org::allbinary::physics::movement::OscillateVelocityMovement', org::allbinary::physics::movement::OscillateVelocityMovement);

