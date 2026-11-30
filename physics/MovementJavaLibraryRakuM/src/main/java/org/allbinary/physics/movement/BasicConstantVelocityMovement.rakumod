# Generated Code Do Not Modify
# package org.allbinary.physics.movement
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::physics::movement::Movement;
need org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface;
my $jci_BasicConstantVelocityMovement;

class org::allbinary::physics::movement::BasicConstantVelocityMovement is org::allbinary::physics::movement::Movement does org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface {
    has $.jf_velocityProperties is rw = Any;
    has $.jf_speedBasicDecimal is rw = Any;
    has $.jf_axisMathVectorUtil is rw = Any;

    submethod TWEAK() { $jci_BasicConstantVelocityMovement or org::allbinary::physics::movement::BasicConstantVelocityMovement.jclinit; }

    method jclinit() {
        return if $jci_BasicConstantVelocityMovement;
        $jci_BasicConstantVelocityMovement = True;
        org::allbinary::physics::movement::Movement.jclinit;
    }

    method initFields_BasicConstantVelocityMovement() {
        $!jf_speedBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').jsget_ZERO_BIGDECIMAL;
        $!jf_axisMathVectorUtil = JR.c('org::allbinary::logic::math::vector::AxisMathVectorUtil').getInstance_0();
        self;
    }
    method jinit_BasicConstantVelocityMovement_2($basicDecimal is copy, $velocityProperties is copy) {
        self.jinit_Movement_0();
        self.initFields_BasicConstantVelocityMovement();
        self.setSpeedBasicDecimal_1($basicDecimal);
        $!jf_velocityProperties = $velocityProperties;
        self;
    }
    method init_3($speedBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
        $!jf_speedBasicDecimal = $speedBasicDecimal;
        my $angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        $!jf_velocityProperties.setVelocityWithBigDecimal_3($speedBasicDecimal, $angleFactory.getAt_1($angle), $angleFactory.getAt_1($otherAngle));
    }
    method moveOutsideRadius_4($layer is copy, $radius is copy, $angle is copy, $otherAngle is copy) {
        my $scaleFactorValue = $!jf_speedBasicDecimal.getScaledFactorValue_0();
        my $xVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateX_2($radius, $angle), $scaleFactorValue)));
        my $yVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateY_2($radius, $angle), $scaleFactorValue)));
        my $zVector = JR.i32((JR.ldiv($!jf_axisMathVectorUtil.calculateZ_2($radius, $otherAngle), $scaleFactorValue)));
        $layer.moveDXYZ_3($xVector, $yVector, $zVector);
    }
    method process_1($layer is copy) {
        $layer.moveDXYZ_3($!jf_velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0(), $!jf_velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0(), $!jf_velocityProperties.getVelocityZBasicDecimalP_0().getScaled_0());
    }
    method toString_0() {
        return $!jf_velocityProperties.toString_0();
    }
    method stop_0() {
        $!jf_velocityProperties.zero_0();
    }
    method getVelocityProperties_0() {
        return $!jf_velocityProperties;
    }
    method setVelocityProperties_1($velocityProperties is copy) {
        $!jf_velocityProperties = $velocityProperties;
    }
    method setSpeedBasicDecimal_1($speedBasicDecimal is copy) {
        $!jf_speedBasicDecimal = $speedBasicDecimal;
    }
    method getSpeedBasicDecimal_0() {
        return $!jf_speedBasicDecimal;
    }
}


JR.register('org::allbinary::physics::movement::BasicConstantVelocityMovement', org::allbinary::physics::movement::BasicConstantVelocityMovement);

