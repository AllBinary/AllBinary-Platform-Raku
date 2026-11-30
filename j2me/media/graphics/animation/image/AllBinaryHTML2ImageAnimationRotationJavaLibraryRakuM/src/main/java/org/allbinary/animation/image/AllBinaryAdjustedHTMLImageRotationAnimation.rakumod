# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation;
my $jci_AllBinaryAdjustedHTMLImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation is org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AllBinaryAdjustedHTMLImageRotationAnimation or org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAdjustedHTMLImageRotationAnimation;
        $jci_AllBinaryAdjustedHTMLImageRotationAnimation = True;
        org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation.jclinit;
    }

    method initFields_AllBinaryAdjustedHTMLImageRotationAnimation() {
        self;
    }
    method jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_AllBinaryHTMLImageRotationAnimation_5($originalImage, $image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryAdjustedHTMLImageRotationAnimation();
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
        self.org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation', org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation);

