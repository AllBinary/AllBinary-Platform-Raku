# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageArrayRotationAnimation;
my $jci_AdjustedImageArrayRotationAnimation;

class org::allbinary::animation::image::AdjustedImageArrayRotationAnimation is org::allbinary::animation::image::ImageArrayRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedImageArrayRotationAnimation or org::allbinary::animation::image::AdjustedImageArrayRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedImageArrayRotationAnimation;
        $jci_AdjustedImageArrayRotationAnimation = True;
        org::allbinary::animation::image::ImageArrayRotationAnimation.jclinit;
    }

    method initFields_AdjustedImageArrayRotationAnimation() {
        self;
    }
    method createAdjustedImageArrayRotationAnimationInfo_2($anyType is copy, $animationBehavior is copy) {
        $jci_AdjustedImageArrayRotationAnimation or org::allbinary::animation::image::AdjustedImageArrayRotationAnimation.jclinit;
        my $imageRotationAnimationInfo = $anyType;
        return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').new.jinit_AdjustedImageArrayRotationAnimation_6($imageRotationAnimationInfo.getImageArray_0(), $imageRotationAnimationInfo.getAngleInfoP_0(), $imageRotationAnimationInfo.getTotalAngle_0(), $imageRotationAnimationInfo.getDx_0(), $imageRotationAnimationInfo.getDy_0(), $animationBehavior);
    }
    method createAnimation_4($imageArray is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        $jci_AdjustedImageArrayRotationAnimation or org::allbinary::animation::image::AdjustedImageArrayRotationAnimation.jclinit;
        return JR.c('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation').new.jinit_AdjustedImageArrayRotationAnimation_6($imageArray, $angleInfo, $totalAngle, JR.i32(-(JR.shr($imageArray[0].getWidth_0(), 2))), JR.i32(-(JR.shr($imageArray[0].getHeight_0(), 2))), $animationBehavior);
    }
    method jinit_AdjustedImageArrayRotationAnimation_6($imageArray is copy, $angleInfo is copy, $totalAngle is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_ImageArrayRotationAnimation_4($imageArray, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AdjustedImageArrayRotationAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        self.setDx_1($dx);
        self.setDy_1($dy);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::ImageArrayRotationAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
    method setDx_1($dx is copy) {
        $!jf_dx = $dx;
    }
    method getDx_0() {
        return $!jf_dx;
    }
    method setDy_1($dy is copy) {
        $!jf_dy = $dy;
    }
    method getDy_0() {
        return $!jf_dy;
    }
}


JR.register('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation', org::allbinary::animation::image::AdjustedImageArrayRotationAnimation);

