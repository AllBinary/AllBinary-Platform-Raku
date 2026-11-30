# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::BasicConstantVelocityMovement;
my $jci_PreciseConstantVelocityMovement;

class org::allbinary::physics::movement::PreciseConstantVelocityMovement is org::allbinary::physics::movement::BasicConstantVelocityMovement {
    has $.jf_accumulatedX is rw = 0;
    has $.jf_accumulatedY is rw = 0;
    has $.jf_accumulatedZ is rw = 0;
    has $.jf_factorValue is rw = 0;

    submethod TWEAK() { $jci_PreciseConstantVelocityMovement or org::allbinary::physics::movement::PreciseConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_PreciseConstantVelocityMovement;
        $jci_PreciseConstantVelocityMovement = True;
        org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit;
    }

    method initFields_PreciseConstantVelocityMovement() {
        $!jf_factorValue = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_VALUE;
        self;
    }
    method jinit_PreciseConstantVelocityMovement_2($basicDecimal is copy, $velocityProperties is copy) {
        self.jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties);
        self.initFields_PreciseConstantVelocityMovement();
        self;
    }
    method init_3($speedBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
    }
    method process_1($layer is copy) {
        my $mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        my $velocityProperties = self.getVelocityProperties_0();
        $!jf_accumulatedX = JR.i32((JR.i64($!jf_accumulatedX + $velocityProperties.getVelocityXBasicDecimalP_0().getUnscaled_0())));
        $!jf_accumulatedY = JR.i32((JR.i64($!jf_accumulatedY + $velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0())));
        $!jf_accumulatedZ = JR.i32((JR.i64($!jf_accumulatedZ + $velocityProperties.getVelocityZBasicDecimalP_0().getUnscaled_0())));
        $layer.moveDXYZ_3(JR.idiv($!jf_accumulatedX, $!jf_factorValue), JR.idiv($!jf_accumulatedY, $!jf_factorValue), JR.idiv($!jf_accumulatedZ, $!jf_factorValue));
        if (($mathUtil.abs_1($!jf_accumulatedX) > $!jf_factorValue)) {
            $!jf_accumulatedX = 0;
        }
        if (($mathUtil.abs_1($!jf_accumulatedY) > $!jf_factorValue)) {
            $!jf_accumulatedY = 0;
        }
        if (($mathUtil.abs_1($!jf_accumulatedZ) > $!jf_factorValue)) {
            $!jf_accumulatedZ = 0;
        }
    }
}


JR.register('org::allbinary::physics::movement::PreciseConstantVelocityMovement', org::allbinary::physics::movement::PreciseConstantVelocityMovement);

