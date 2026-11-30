# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::RightToLeftImageAnimation;
my $jci_AdjustedRightToLeftImageAnimation;

class org::allbinary::animation::image::AdjustedRightToLeftImageAnimation is org::allbinary::animation::image::RightToLeftImageAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedRightToLeftImageAnimation or org::allbinary::animation::image::AdjustedRightToLeftImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedRightToLeftImageAnimation;
        $jci_AdjustedRightToLeftImageAnimation = True;
        org::allbinary::animation::image::RightToLeftImageAnimation.jclinit;
    }

    method initFields_AdjustedRightToLeftImageAnimation() {
        self;
    }
    method jinit_AdjustedRightToLeftImageAnimation_4($image is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_RightToLeftImageAnimation_2($image, $animationBehavior);
        self.initFields_AdjustedRightToLeftImageAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        $!jf_dx = $dx;
        $!jf_dy = $dy;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::RightToLeftImageAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::image::AdjustedRightToLeftImageAnimation', org::allbinary::animation::image::AdjustedRightToLeftImageAnimation);

