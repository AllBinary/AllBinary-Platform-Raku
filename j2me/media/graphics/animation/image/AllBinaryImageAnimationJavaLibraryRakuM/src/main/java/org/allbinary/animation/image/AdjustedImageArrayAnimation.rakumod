# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageArrayAnimation;
my $jci_AdjustedImageArrayAnimation;

class org::allbinary::animation::image::AdjustedImageArrayAnimation is org::allbinary::animation::image::ImageArrayAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedImageArrayAnimation or org::allbinary::animation::image::AdjustedImageArrayAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedImageArrayAnimation;
        $jci_AdjustedImageArrayAnimation = True;
        org::allbinary::animation::image::ImageArrayAnimation.jclinit;
    }

    method initFields_AdjustedImageArrayAnimation() {
        self;
    }
    method jinit_AdjustedImageArrayAnimation_4($imageArray is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_ImageArrayAnimation_2($imageArray, $animationBehavior);
        self.initFields_AdjustedImageArrayAnimation();
        self.init_2($dx, $dy);
        self;
    }
    method init_2($dx is copy, $dy is copy) {
        self.setDx_1($dx);
        self.setDy_1($dy);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::image::ImageArrayAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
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


JR.register('org::allbinary::animation::image::AdjustedImageArrayAnimation', org::allbinary::animation::image::AdjustedImageArrayAnimation);

