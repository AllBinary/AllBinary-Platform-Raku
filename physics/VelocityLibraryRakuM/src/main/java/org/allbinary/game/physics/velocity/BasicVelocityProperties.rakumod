# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::velocity::BasicVelocityInterface;
my $jci_BasicVelocityProperties;

class org::allbinary::game::physics::velocity::BasicVelocityProperties is java::lang::Object does org::allbinary::game::physics::velocity::BasicVelocityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_velocityXBasicDecimal is rw = Any;
    has $.jf_velocityYBasicDecimal is rw = Any;
    has $.jf_velocityZBasicDecimal is rw = Any;
    has $.jf_axisMathVectorUtil is rw = Any;
    has $.jf_directionUtil is rw = Any;

    submethod TWEAK() { $jci_BasicVelocityProperties or org::allbinary::game::physics::velocity::BasicVelocityProperties.jclinit; }

    method jclinit() {
        return if $jci_BasicVelocityProperties;
        $jci_BasicVelocityProperties = True;
    }

    method initFields_BasicVelocityProperties() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_axisMathVectorUtil = JR.c('org::allbinary::logic::math::vector::AxisMathVectorUtil').getInstance_0();
        $!jf_directionUtil = JR.c('org::allbinary::direction::DirectionUtil').getInstance_0();
        self;
    }
    method jinit_BasicVelocityProperties_0() {
        self.jinit_Object_0();
        self.initFields_BasicVelocityProperties();
        $!jf_velocityXBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_velocityYBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        $!jf_velocityZBasicDecimal = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
        self;
    }
    method zero_0() {
        $!jf_velocityXBasicDecimal.setint_1(0);
        $!jf_velocityYBasicDecimal.setint_1(0);
        $!jf_velocityZBasicDecimal.setint_1(0);
    }
    method getVelocityXBasicDecimalP_0() {
        return $!jf_velocityXBasicDecimal;
    }
    method getVelocityYBasicDecimalP_0() {
        return $!jf_velocityYBasicDecimal;
    }
    method getVelocityZBasicDecimalP_0() {
        return $!jf_velocityZBasicDecimal;
    }
    method setVelocityWithBigDecimalAndDirection_3($magnitudeBasicDecimal is copy, $direction is copy, $otherDirection is copy) {
        my $angle = $!jf_directionUtil.getAngle_1($direction);
        my $otherAngle = $!jf_directionUtil.getAngle_1($otherDirection);
        self.setVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle);
    }
    method setVelocityWithDirection_3($magnitude is copy, $direction is copy, $otherDirection is copy) {
        my $angle = $!jf_directionUtil.getAngle_1($direction);
        my $otherAngle = $!jf_directionUtil.getAngle_1($otherDirection);
        self.setVelocity_3($magnitude, $angle, $otherAngle);
    }
    method addVelocityWithBigDecimalAndDirection_3($magnitudeBasicDecimal is copy, $direction is copy, $otherDirection is copy) {
        my $angle = $!jf_directionUtil.getAngle_1($direction);
        my $otherAngle = $!jf_directionUtil.getAngle_1($otherDirection);
        self.addVelocityWithBigDecimal_3($magnitudeBasicDecimal, $angle, $otherAngle);
    }
    method addVelocityWithDirection_3($magnitude is copy, $direction is copy, $otherDirection is copy) {
        my $angle = $!jf_directionUtil.getAngle_1($direction);
        my $otherAngle = $!jf_directionUtil.getAngle_1($otherDirection);
        self.addVelocity_3($magnitude, $angle, $otherAngle);
    }
    method setVelocityWithBigDecimal_3($magnitudeBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
        my $magnitude = $magnitudeBasicDecimal.getUnscaled_0();
        self.setVelocity_3($magnitude, $angle, $otherAngle);
    }
    method addVelocityWithBigDecimal_3($magnitudeBasicDecimal is copy, $angle is copy, $otherAngle is copy) {
        my $magnitude = $magnitudeBasicDecimal.getUnscaled_0();
        self.addVelocity_3($magnitude, $angle, $otherAngle);
    }
    method setVelocity_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        self.setVelocityi_3($magnitude, $angle.getValue_0(), $otherAngle.getValue_0());
    }
    method addVelocity_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        self.addVelocityi_3($magnitude, $angle.getValue_0(), $otherAngle.getValue_0());
    }
    method setVelocityi_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        my $xVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateX_2($magnitude, $angle), $!jf_velocityXBasicDecimal.getScaledFactorValue_0()));
        my $yVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateY_2($magnitude, $angle), $!jf_velocityYBasicDecimal.getScaledFactorValue_0()));
        my $zVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateZ_2($magnitude, $otherAngle), $!jf_velocityZBasicDecimal.getScaledFactorValue_0()));
        $!jf_velocityXBasicDecimal.setlong_1($xVector);
        $!jf_velocityYBasicDecimal.setlong_1($yVector);
        $!jf_velocityZBasicDecimal.setlong_1($zVector);
    }
    method addVelocityi_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        my $xVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateX_2($magnitude, $angle), $!jf_velocityXBasicDecimal.getScaledFactorValue_0()));
        my $yVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateY_2($magnitude, $angle), $!jf_velocityYBasicDecimal.getScaledFactorValue_0()));
        my $zVector = (JR.ldiv($!jf_axisMathVectorUtil.calculateZ_2($magnitude, $otherAngle), $!jf_velocityZBasicDecimal.getScaledFactorValue_0()));
        $!jf_velocityXBasicDecimal.addlong_1($xVector);
        $!jf_velocityYBasicDecimal.addlong_1($yVector);
        $!jf_velocityZBasicDecimal.addlong_1($zVector);
    }
    method toString_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1('Velocity ');
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.append_1($stringUtil.toString_1($!jf_velocityXBasicDecimal));
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.append_1($stringUtil.toString_1($!jf_velocityYBasicDecimal));
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.append_1($stringUtil.toString_1($!jf_velocityZBasicDecimal));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::physics::velocity::BasicVelocityProperties', org::allbinary::game::physics::velocity::BasicVelocityProperties);

