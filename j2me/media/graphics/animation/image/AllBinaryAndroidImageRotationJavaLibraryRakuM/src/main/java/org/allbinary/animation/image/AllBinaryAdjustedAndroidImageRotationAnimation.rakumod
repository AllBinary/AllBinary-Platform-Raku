# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation;
my $jci_AllBinaryAdjustedAndroidImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation is org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AllBinaryAdjustedAndroidImageRotationAnimation or org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAdjustedAndroidImageRotationAnimation;
        $jci_AllBinaryAdjustedAndroidImageRotationAnimation = True;
        org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation.jclinit;
    }

    method initFields_AllBinaryAdjustedAndroidImageRotationAnimation() {
        self;
    }
    method jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($originalImage, $image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryAdjustedAndroidImageRotationAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        $!jf_dx = $dx;
        $!jf_dy = $dy;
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
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation', org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation);

