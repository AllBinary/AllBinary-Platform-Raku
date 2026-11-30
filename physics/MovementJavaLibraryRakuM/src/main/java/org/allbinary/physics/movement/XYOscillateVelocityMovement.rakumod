# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_XYOscillateVelocityMovement;

class org::allbinary::physics::movement::XYOscillateVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_oscillateMin is rw = 0;
    has $.jf_oscillateMax is rw = 0;
    has $.jf_oscillate is rw = 0;
    has $.jf_oscillatePositive is rw = False;

    submethod TWEAK() { $jci_XYOscillateVelocityMovement or org::allbinary::physics::movement::XYOscillateVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_XYOscillateVelocityMovement;
        $jci_XYOscillateVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_XYOscillateVelocityMovement() {
        self;
    }
    method jinit_XYOscillateVelocityMovement_3($speedBasicDecimal is copy, $oscillateMin is copy, $oscillateMax is copy) {
        self.jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, JR.c('org::allbinary::game::physics::velocity::VelocityProperties').new.jinit_VelocityProperties_2(JR.i32($speedBasicDecimal.getUnscaled_0()), JR.i32($speedBasicDecimal.getUnscaled_0())));
        self.initFields_XYOscillateVelocityMovement();
        $!jf_oscillateMin = $oscillateMin;
        $!jf_oscillateMax = $oscillateMax;
        self;
    }
    method process_1($layer is copy) {
        self.org::allbinary::physics::movement::BasicConstantVelocityMovement::process_1($layer);
        if (($!jf_oscillate < $!jf_oscillateMin)) {
            $!jf_oscillatePositive = True;
            self.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addint_1(3000);
        } elsif (($!jf_oscillate > $!jf_oscillateMax)) {
            $!jf_oscillatePositive = False;
            self.getVelocityProperties_0().getVelocityYBasicDecimalP_0().subtractint_1(3000);
        }
        if ($!jf_oscillatePositive) {
            JR.inc('INT', $!jf_oscillate, 1);
            self.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addint_1(5000);
        } else {
            JR.inc('INT', $!jf_oscillate, -1);
            self.getVelocityProperties_0().getVelocityXBasicDecimalP_0().subtractint_1(5000);
        }
    }
}


JR.register('org::allbinary::physics::movement::XYOscillateVelocityMovement', org::allbinary::physics::movement::XYOscillateVelocityMovement);

