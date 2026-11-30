# Generated Code Do Not Modify
# package org.allbinary.animation.compound
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
my $jci_SimultaneousCompoundRotationAnimation;

class org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_animationInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_SimultaneousCompoundRotationAnimation or org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_SimultaneousCompoundRotationAnimation;
        $jci_SimultaneousCompoundRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_SimultaneousCompoundRotationAnimation() {
        self;
    }
    method jinit_SimultaneousCompoundRotationAnimation_2($animationInterfaceArray is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), $animationBehavior);
        self.initFields_SimultaneousCompoundRotationAnimation();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        self;
    }
    method setFrame_1($frameIndex is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].setFrame_1($frameIndex);
        }
        }
    }
    method getFrame_0() {
        return $!jf_animationInterfaceArray[0].getFrame_0();
    }
    method getAnimationSize_0() {
        return $!jf_animationInterfaceArray[0].getAnimationSize_0();
    }
    method getSize_0() {
        return $!jf_animationInterfaceArray[0].getSize_0();
    }
    method previousFrame_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].previousFrame_0();
        }
        }
    }
    method nextFrame_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].nextFrame_0();
        }
        }
    }
    method previousRotation_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].previousRotation_0();
        }
        }
    }
    method nextRotation_0() {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].nextRotation_0();
        }
        }
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].paintXY_3($graphics, $x, $y);
        }
        }
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].paintThreedXYZ_4($graphics, $x, $y, $z);
        }
        }
    }
    method setFrameByDirection_1($direction is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].setFrameByDirection_1($direction);
        }
        }
    }
    method setFrameToAngle_1($angle is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].setFrameToAngle_1($angle);
        }
        }
    }
    method adjustFrameToAngle_1($newAngle is copy) {
        self.adjustFrame_1($newAngle.getValue_0());
    }
    method adjustFrame_1($angle is copy) {
        {
            my $index = $!jf_animationInterfaceArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_animationInterfaceArray[$index].adjustFrame_1($angle);
        }
        }
    }
    method getAngleInfoP_0() {
        return $!jf_animationInterfaceArray[0].getAngleInfoP_0();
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


JR.register('org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation', org::allbinary::animation::compound::SimultaneousCompoundRotationAnimation);

