# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
my $jci_NullRotationAnimation;

class org::allbinary::animation::NullRotationAnimation is org::allbinary::animation::RotationAnimation {

    submethod TWEAK() { $jci_NullRotationAnimation or org::allbinary::animation::NullRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_NullRotationAnimation;
        $jci_NullRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_NullRotationAnimation() {
        self;
    }
    method createTotalAngle_3($angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        $jci_NullRotationAnimation or org::allbinary::animation::NullRotationAnimation.jclinit;
        return JR.c('org::allbinary::animation::NullRotationAnimation').new.jinit_NullRotationAnimation_3($angleInfo, JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.idiv($totalAngle, $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior);
    }
    method createQuarter_1($animationBehavior is copy) {
        $jci_NullRotationAnimation or org::allbinary::animation::NullRotationAnimation.jclinit;
        return JR.c('org::allbinary::animation::NullRotationAnimation').new.jinit_NullRotationAnimation_3(JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_QUARTER_TOTAL_ANGLE), JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(4), $animationBehavior);
    }
    method jinit_NullRotationAnimation_3($angleInfo is copy, $circularIndexUtil is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3($angleInfo, $circularIndexUtil, $animationBehavior);
        self.initFields_NullRotationAnimation();
        self;
    }
    method getAnimationSize_0() {
        return 0;
    }
}


JR.register('org::allbinary::animation::NullRotationAnimation', org::allbinary::animation::NullRotationAnimation);

