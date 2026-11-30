# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::Movement;
my $jci_ConstantVelocityNotifyViewChangeMovement;

class org::allbinary::physics::movement::ConstantVelocityNotifyViewChangeMovement is org::allbinary::physics::movement::Movement {
    has $.jf_basicVelocityProperties is rw = Any;
    has $.jf_speedBasicDecimal is rw = Any;
    has $.jf_axisMathVectorUtil is rw = Any;

    submethod TWEAK() { $jci_ConstantVelocityNotifyViewChangeMovement or org::allbinary::physics::movement::ConstantVelocityNotifyViewChangeMovement.jclinit; }

    method jclinit() {
        return if $jci_ConstantVelocityNotifyViewChangeMovement;
        $jci_ConstantVelocityNotifyViewChangeMovement = True;
        org::allbinary::physics::movement::Movement.jclinit;
    }

    method initFields_ConstantVelocityNotifyViewChangeMovement() {
        $!jf_axisMathVectorUtil = JR.c('org::allbinary::logic::math::vector::AxisMathVectorUtil').getInstance_0();
        self;
    }
    method jinit_ConstantVelocityNotifyViewChangeMovement_0() {
        self.jinit_Movement_0();
        self.initFields_ConstantVelocityNotifyViewChangeMovement();
        $!jf_speedBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').jsget_ZERO_BIGDECIMAL;
        $!jf_basicVelocityProperties = JR.c('org::allbinary::game::physics::velocity::BasicVelocityProperties').new.jinit_BasicVelocityProperties_0();
        self;
    }
    method init_3($speedBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
        $!jf_speedBasicDecimal = $speedBasicDecimal;
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        $!jf_basicVelocityProperties.setVelocityWithBigDecimal_3($speedBasicDecimal, $angleFactory.getAt_1($angle), $angleFactory.getAt_1($otherAngle));
    }
    method moveOutsideRadius_4($layer is copy, $radius is copy, $angle is copy, $otherAngle is copy) {
        my $scaleFactorValue = $!jf_speedBasicDecimal.getScaledFactorValue_0();
        my $xVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateX_2($radius, $angle), $scaleFactorValue)));
        my $yVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateY_2($radius, $angle), $scaleFactorValue)));
        my $zVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateZ_2($radius, $otherAngle), $scaleFactorValue)));
        $layer.moveDXYZ_3($xVector, $yVector, $zVector);
    }
    method process_1($layer is copy) {
        my $x = $!jf_basicVelocityProperties.getVelocityXBasicDecimalP_0().getScaled_0();
        my $y = $!jf_basicVelocityProperties.getVelocityYBasicDecimalP_0().getScaled_0();
        my $z = $!jf_basicVelocityProperties.getVelocityZBasicDecimalP_0().getScaled_0();
        $layer.moveDXYZ_3($x, $y, $z);
        if (((($x != 0) || ($y != 0)) || ($z != 0))) {
            $layer.onViewPositionChangeEvent_0();
        }
    }
    method stop_0() {
        $!jf_basicVelocityProperties.zero_0();
    }
}


JR.register('org::allbinary::physics::movement::ConstantVelocityNotifyViewChangeMovement', org::allbinary::physics::movement::ConstantVelocityNotifyViewChangeMovement);

