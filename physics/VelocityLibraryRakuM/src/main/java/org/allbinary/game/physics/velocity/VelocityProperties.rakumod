# Generated Code Do Not Modify
# package org.allbinary.game.physics.velocity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::physics::velocity::BasicVelocityProperties;
need org::allbinary::game::physics::velocity::VelocityInterface;
my $jci_VelocityProperties;
my $jsf_VelocityProperties__NULL_VELOCITY_PROPERTIES = Any;

class org::allbinary::game::physics::velocity::VelocityProperties is org::allbinary::game::physics::velocity::BasicVelocityProperties does org::allbinary::game::physics::velocity::VelocityInterface {
    has $.jf_maxForwardVelocity is rw = 0;
    has $.jf_maxReverseVelocity is rw = 0;

    submethod TWEAK() { $jci_VelocityProperties or org::allbinary::game::physics::velocity::VelocityProperties.jclinit; }

    method jclinit() {
        return if $jci_VelocityProperties;
        $jci_VelocityProperties = True;
        org::allbinary::game::physics::velocity::BasicVelocityProperties.jclinit;
        $jsf_VelocityProperties__NULL_VELOCITY_PROPERTIES = JR.c('org::allbinary::game::physics::velocity::VelocityProperties').new.jinit_VelocityProperties_2(0, 0);
    }
    method jsget_NULL_VELOCITY_PROPERTIES() is rw { $jci_VelocityProperties or org::allbinary::game::physics::velocity::VelocityProperties.jclinit; $jsf_VelocityProperties__NULL_VELOCITY_PROPERTIES }

    method initFields_VelocityProperties() {
        self;
    }
    method jinit_VelocityProperties_2($maxForwardVelocity is copy, $maxReverseVelocity is copy) {
        self.jinit_BasicVelocityProperties_0();
        self.initFields_VelocityProperties();
        self.setMaxForwardVelocity_1($maxForwardVelocity);
        self.setMaxReverseVelocity_1($maxReverseVelocity);
        self;
    }
    method getMaxForwardVelocity_0() {
        return $!jf_maxForwardVelocity;
    }
    method setMaxForwardVelocity_1($maxForwardVelocity is copy) {
        $!jf_maxForwardVelocity = $maxForwardVelocity;
    }
    method getMaxReverseVelocity_0() {
        return $!jf_maxReverseVelocity;
    }
    method setMaxReverseVelocity_1($maxReverseVelocity is copy) {
        $!jf_maxReverseVelocity = $maxReverseVelocity;
    }
    method limitMaxXYForwardVelocity_0() {
        self.limitMaxXYVelocity_1(self.getMaxForwardVelocity_0());
    }
    method limitMaxXYReverseVelocity_0() {
        self.limitMaxXYVelocity_1(self.getMaxReverseVelocity_0());
    }
    method limitMaxYForwardVelocity_0() {
        self.limitMaxYVelocity_1(self.getMaxForwardVelocity_0());
    }
    method limitMaxYReverseVelocity_0() {
        self.limitMaxYVelocity_1(self.getMaxReverseVelocity_0());
    }
    method limitMaxXForwardVelocity_0() {
        self.limitMaxXVelocity_1(self.getMaxForwardVelocity_0());
    }
    method limitMaxXReverseVelocity_0() {
        self.limitMaxXVelocity_1(self.getMaxReverseVelocity_0());
    }
    method isOverXYMaxForwardVelocity_0() {
        return self.isOverXYMaxVelocity_1(self.getMaxForwardVelocity_0());
    }
    method isOverXYMaxReverseVelocity_0() {
        return self.isOverXYMaxVelocity_1(self.getMaxReverseVelocity_0());
    }
    method limitXYToForwardAndReverseMaxVelocity_0() {
        self.limitMaxXYForwardVelocity_0();
        self.limitMaxXYReverseVelocity_0();
    }
    method limitMaxXYVelocity_1($maxVelocity is copy) {
        self.limitMaxXVelocity_1($maxVelocity);
        self.limitMaxYVelocity_1($maxVelocity);
    }
    method limitMaxPositiveYVelocity_1($maxVelocity is copy) {
        if ((self.jf_velocityYBasicDecimal.getUnscaled_0() > $maxVelocity)) {
            self.jf_velocityYBasicDecimal.setint_1($maxVelocity);
        }
    }
    method limitMaxNegativeYVelocity_1($maxVelocity is copy) {
        if ((self.jf_velocityYBasicDecimal.getUnscaled_0() < JR.i32(-$maxVelocity))) {
            self.jf_velocityYBasicDecimal.setint_1(JR.i32(-$maxVelocity));
        }
    }
    method limitMaxYVelocity_1($maxVelocity is copy) {
        self.limitMaxPositiveYVelocity_1($maxVelocity);
        self.limitMaxNegativeYVelocity_1($maxVelocity);
    }
    method limitMaxXVelocity_1($maxVelocity is copy) {
        if ((self.jf_velocityXBasicDecimal.getUnscaled_0() > $maxVelocity)) {
            self.jf_velocityXBasicDecimal.setint_1($maxVelocity);
        }
        if ((self.jf_velocityXBasicDecimal.getUnscaled_0() < JR.i32(-$maxVelocity))) {
            self.jf_velocityXBasicDecimal.setint_1(JR.i32(-$maxVelocity));
        }
    }
    method isOverXYMaxVelocity_1($maxVelocity is copy) {
        if ((self.jf_velocityXBasicDecimal.getUnscaled_0() > $maxVelocity)) {
            return True;
        }
        if ((self.jf_velocityXBasicDecimal.getUnscaled_0() < JR.i32(-$maxVelocity))) {
            return True;
        }
        if ((self.jf_velocityYBasicDecimal.getUnscaled_0() > $maxVelocity)) {
            return True;
        }
        if ((self.jf_velocityYBasicDecimal.getUnscaled_0() < JR.i32(-$maxVelocity))) {
            return True;
        }
        return False;
    }
    method setVelocityi_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        self.org::allbinary::game::physics::velocity::BasicVelocityProperties::setVelocityi_3($magnitude, $angle, $otherAngle);
        self.limitXYToForwardAndReverseMaxVelocity_0();
    }
    method addVelocityi_3($magnitude is copy, $angle is copy, $otherAngle is copy) {
        self.org::allbinary::game::physics::velocity::BasicVelocityProperties::addVelocityi_3($magnitude, $angle, $otherAngle);
        self.limitXYToForwardAndReverseMaxVelocity_0();
    }
}


JR.register('org::allbinary::game::physics::velocity::VelocityProperties', org::allbinary::game::physics::velocity::VelocityProperties);

