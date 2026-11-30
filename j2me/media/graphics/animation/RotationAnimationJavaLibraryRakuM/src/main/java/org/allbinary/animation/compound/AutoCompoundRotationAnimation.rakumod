# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
need org::allbinary::animation::compound::CompoundAnimationInterface;
my $jci_AutoCompoundRotationAnimation;

class org::allbinary::animation::compound::AutoCompoundRotationAnimation is org::allbinary::animation::RotationAnimation does org::allbinary::animation::compound::CompoundAnimationInterface {
    has $.jf_animationInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_AutoCompoundRotationAnimation or org::allbinary::animation::compound::AutoCompoundRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AutoCompoundRotationAnimation;
        $jci_AutoCompoundRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_AutoCompoundRotationAnimation() {
        self;
    }
    method jinit_AutoCompoundRotationAnimation_2($animationInterfaceArray is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), $animationBehavior);
        self.initFields_AutoCompoundRotationAnimation();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_animationInterfaceArray.elems);
        self;
    }
    method setFrame_1($index is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].setFrame_1($index);
    }
    method getFrame_0() {
        return $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].getFrame_0();
    }
    method getAnimationSize_0() {
        return $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].getAnimationSize_0();
    }
    method getSize_0() {
        return $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].getSize_0();
    }
    method previousFrame_0() {
        self.jf_circularIndexUtil.previous_0();
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].previousFrame_0();
    }
    method nextFrame_0() {
        self.jf_circularIndexUtil.next_0();
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].nextFrame_0();
    }
    method previousRotation_0() {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].previousRotation_0();
    }
    method nextRotation_0() {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].nextRotation_0();
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].paintXY_3($graphics, $x, $y);
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].paintThreedXYZ_4($graphics, $x, $y, $z);
    }
    method getCurrentAnimation_0() {
        return $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()];
    }
    method nextAnimation_0() {
        my $frame = self.getFrame_0();
        self.jf_circularIndexUtil.next_0();
        self.setFrame_1($frame);
    }
    method previousAnimation_0() {
        my $frame = self.getFrame_0();
        self.jf_circularIndexUtil.previous_0();
        self.setFrame_1($frame);
    }
    method setAnimation_1($index is copy) {
        my $frame = self.getFrame_0();
        self.jf_circularIndexUtil.setIndex_1($index);
        self.setFrame_1($frame);
    }
    method setFrameByDirection_1($direction is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].setFrameByDirection_1($direction);
    }
    method setFrameToAngle_1($angle is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].setFrameToAngle_1($angle);
    }
    method adjustFrameToAngle_1($newAngle is copy) {
        self.adjustFrame_1($newAngle.getValue_0());
    }
    method adjustFrame_1($angle is copy) {
        $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].adjustFrame_1($angle);
    }
    method getAngleInfoP_0() {
        return $!jf_animationInterfaceArray[self.jf_circularIndexUtil.getIndex_0()].getAngleInfoP_0();
    }
    method getAnimationInterfaceArray_0() {
        return $!jf_animationInterfaceArray;
    }
    method setAnimationInterfaceArray_1($animationInterfaceArray is copy) {
        $!jf_animationInterfaceArray = $animationInterfaceArray;
    }
    method set_1($gl is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].set_1($gl);
        }
        }
    }
}


JR.register('org::allbinary::animation::compound::AutoCompoundRotationAnimation', org::allbinary::animation::compound::AutoCompoundRotationAnimation);

