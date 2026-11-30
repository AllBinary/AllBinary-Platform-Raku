# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::animation::RotationAnimationInterface;
my $jci_RotationAnimation;

class org::allbinary::animation::RotationAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::animation::RotationAnimationInterface {
    has $.jf_frameUtil is rw = Any;
    has $.jf_directionUtil is rw = Any;
    has $.jf_angleInfo is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;

    submethod TWEAK() { $jci_RotationAnimation or org::allbinary::animation::RotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_RotationAnimation;
        $jci_RotationAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_RotationAnimation() {
        $!jf_frameUtil = JR.c('org::allbinary::math::FrameUtil').getInstance_0();
        $!jf_directionUtil = JR.c('org::allbinary::direction::DirectionUtil').getInstance_0();
        self;
    }
    method jinit_RotationAnimation_3($angleInfo is copy, $circularIndexUtil is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_RotationAnimation();
        $!jf_angleInfo = $angleInfo;
        $!jf_circularIndexUtil = $circularIndexUtil;
        self;
    }
    method nextRotationX_0() {
    }
    method previousRotationX_0() {
    }
    method nextRotation_0() {
        $!jf_angleInfo.adjustAngle_1($!jf_circularIndexUtil.next_0());
    }
    method previousRotation_0() {
        $!jf_angleInfo.adjustAngle_1($!jf_circularIndexUtil.previous_0());
    }
    method nextRotationZ_0() {
    }
    method previousRotationZ_0() {
    }
    method setFrame_1($index is copy) {
        $!jf_circularIndexUtil.setIndex_1($index);
        my $newFrame = $!jf_circularIndexUtil.getIndex_0();
        $!jf_angleInfo.adjustAngle_1($newFrame);
    }
    method setFrameByDirection_1($direction is copy) {
        my $angle = $!jf_directionUtil.getFrameAngle_1($direction);
        self.adjustFrameToAngle_1($angle);
    }
    method setFrameToAngle_1($angle is copy) {
        self.adjustFrameToAngle_1($angle);
    }
    method adjustFrameToAngle_1($angle is copy) {
        self.adjustFrame_1($angle.getValue_0());
    }
    method adjustFrame_1($angle is copy) {
        self.setFrame_1($!jf_frameUtil.getFrameForAngle_2($angle, $!jf_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()));
    }
    method getFrame_0() {
        return $!jf_circularIndexUtil.getIndex_0();
    }
    method getSize_0() {
        return $!jf_circularIndexUtil.getSize_0();
    }
    method getAngleInfoP_0() {
        return $!jf_angleInfo;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.org::allbinary::animation::IndexedAnimation::toString_0()).append_1('circularIndexUtil: ').append_1($!jf_circularIndexUtil.toString_0()).append_1('angleInfo: ').append_1($!jf_angleInfo.toString_0()).toString_0();
    }
}


JR.register('org::allbinary::animation::RotationAnimation', org::allbinary::animation::RotationAnimation);

