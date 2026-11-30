# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageArrayBaseRotationAnimation;
my $jci_ImageArrayRotationAnimation;

class org::allbinary::animation::image::ImageArrayRotationAnimation is org::allbinary::animation::image::ImageArrayBaseRotationAnimation {
    has $.jf_expectedTotalFrames is rw = 0;

    submethod TWEAK() { $jci_ImageArrayRotationAnimation or org::allbinary::animation::image::ImageArrayRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayRotationAnimation;
        $jci_ImageArrayRotationAnimation = True;
        org::allbinary::animation::image::ImageArrayBaseRotationAnimation.jclinit;
    }

    method initFields_ImageArrayRotationAnimation() {
        self;
    }
    method createAnimation_2($anyType is copy, $animationBehavior is copy) {
        $jci_ImageArrayRotationAnimation or org::allbinary::animation::image::ImageArrayRotationAnimation.jclinit;
        my $imageRotationAnimationInfo = $anyType;
        return JR.c('org::allbinary::animation::image::ImageArrayRotationAnimation').new.jinit_ImageArrayRotationAnimation_4($imageRotationAnimationInfo.getImageArray_0(), $imageRotationAnimationInfo.getAngleInfoP_0(), $imageRotationAnimationInfo.getTotalAngle_0(), $animationBehavior);
    }
    method jinit_ImageArrayRotationAnimation_4($imageArray is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        self.jinit_ImageArrayBaseRotationAnimation_3($imageArray, $angleInfo, $animationBehavior);
        self.initFields_ImageArrayRotationAnimation();
        self.initImageArray_3($imageArray, $angleInfo, $totalAngle);
        self;
    }
    method initImageArray_3($imageArray is copy, $angleInfo is copy, $totalAngle is copy) {
        $!jf_expectedTotalFrames = JR.idiv($totalAngle, self.jf_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0());
        self.jf_angleInfo.adjustAngle_1(0);
        if (($!jf_expectedTotalFrames != self.getSize_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Wrong Number of Frames'));
        }
    }
    method setImageArray_1($imageArray is copy) {
        self.org::allbinary::animation::image::ImageArrayBaseRotationAnimation::setImageArray_1($imageArray);
        self.jf_angleInfo.adjustAngle_1(0);
    }
}


JR.register('org::allbinary::animation::image::ImageArrayRotationAnimation', org::allbinary::animation::image::ImageArrayRotationAnimation);

