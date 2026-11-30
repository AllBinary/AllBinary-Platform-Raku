# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageBaseRotationAnimation;
my $jci_AdjustedImageBaseRotationAnimation;

class org::allbinary::animation::image::AdjustedImageBaseRotationAnimation is org::allbinary::animation::image::ImageBaseRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedImageBaseRotationAnimation or org::allbinary::animation::image::AdjustedImageBaseRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedImageBaseRotationAnimation;
        $jci_AdjustedImageBaseRotationAnimation = True;
        org::allbinary::animation::image::ImageBaseRotationAnimation.jclinit;
    }

    method initFields_AdjustedImageBaseRotationAnimation() {
        self;
    }
    method jinit_AdjustedImageBaseRotationAnimation_6($image is copy, $angleInfo is copy, $totalAngle is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AdjustedImageBaseRotationAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        $!jf_dx = $dx;
        $!jf_dy = $dy;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AdjustedImageBaseRotationAnimation', org::allbinary::animation::image::AdjustedImageBaseRotationAnimation);

