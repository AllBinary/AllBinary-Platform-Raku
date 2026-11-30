# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::LeftToRightImageAnimation;
my $jci_AdjustedLeftToRightImageAnimation;

class org::allbinary::animation::image::AdjustedLeftToRightImageAnimation is org::allbinary::animation::image::LeftToRightImageAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedLeftToRightImageAnimation or org::allbinary::animation::image::AdjustedLeftToRightImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedLeftToRightImageAnimation;
        $jci_AdjustedLeftToRightImageAnimation = True;
        org::allbinary::animation::image::LeftToRightImageAnimation.jclinit;
    }

    method initFields_AdjustedLeftToRightImageAnimation() {
        self;
    }
    method jinit_AdjustedLeftToRightImageAnimation_5($image is copy, $sequenceArray is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_LeftToRightImageAnimation_3($image, $sequenceArray, $animationBehavior);
        self.initFields_AdjustedLeftToRightImageAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        $!jf_dx = $dx;
        $!jf_dy = $dy;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::LeftToRightImageAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AdjustedLeftToRightImageAnimation', org::allbinary::animation::image::AdjustedLeftToRightImageAnimation);

