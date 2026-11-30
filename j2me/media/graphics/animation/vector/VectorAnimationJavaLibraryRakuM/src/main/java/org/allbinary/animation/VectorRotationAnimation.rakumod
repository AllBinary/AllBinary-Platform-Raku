# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorBaseRotationAnimation;
my $jci_VectorRotationAnimation;

class org::allbinary::animation::VectorRotationAnimation is org::allbinary::animation::VectorBaseRotationAnimation {

    submethod TWEAK() { $jci_VectorRotationAnimation or org::allbinary::animation::VectorRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_VectorRotationAnimation;
        $jci_VectorRotationAnimation = True;
        org::allbinary::animation::VectorBaseRotationAnimation.jclinit;
    }

    method initFields_VectorRotationAnimation() {
        self;
    }
    method jinit_VectorRotationAnimation_3($currentPoints is copy, $basicColor is copy, $animationBehavior is copy) {
        self.jinit_VectorBaseRotationAnimation_4(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16((JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, $currentPoints.elems)))), $currentPoints, $basicColor, $animationBehavior);
        self.initFields_VectorRotationAnimation();
        self.jf_angleInfo.adjustAngle_1(self.getFrame_0());
        self;
    }
    method setFrameByDirection_1($direction is copy) {
        my $angle = self.jf_directionUtil.getFrameAngle_1($direction);
        self.adjustFrameToAngle_1($angle);
    }
    method setFrameToAngle_1($angle is copy) {
        self.adjustFrameToAngle_1($angle);
    }
    method setFrame_1($index is copy) {
        self.org::allbinary::animation::VectorBaseRotationAnimation::setFrame_1($index);
        self.jf_angleInfo.adjustAngle_1(self.getFrame_0());
    }
    method adjustFrame_1($newAngle is copy) {
        self.setFrame_1(self.jf_frameUtil.getFrameForAngle_2($newAngle, self.jf_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()));
    }
    method adjustFrameToAngle_1($newAngle is copy) {
        self.adjustFrame_1($newAngle.getValue_0());
    }
}


JR.register('org::allbinary::animation::VectorRotationAnimation', org::allbinary::animation::VectorRotationAnimation);

