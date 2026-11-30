# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation;
my $jci_AllBinaryAdjustedJ2SEImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation is org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AllBinaryAdjustedJ2SEImageRotationAnimation or org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAdjustedJ2SEImageRotationAnimation;
        $jci_AllBinaryAdjustedJ2SEImageRotationAnimation = True;
        org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation.jclinit;
    }

    method initFields_AllBinaryAdjustedJ2SEImageRotationAnimation() {
        self;
    }
    method jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_AllBinaryJ2SEImageRotationAnimation_5($originalImage, $image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryAdjustedJ2SEImageRotationAnimation();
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
        self.org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation', org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation);

