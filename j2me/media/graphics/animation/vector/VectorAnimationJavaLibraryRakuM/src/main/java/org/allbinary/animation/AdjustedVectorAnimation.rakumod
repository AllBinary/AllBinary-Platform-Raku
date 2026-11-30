# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorAnimation;
my $jci_AdjustedVectorAnimation;

class org::allbinary::animation::AdjustedVectorAnimation is org::allbinary::animation::VectorAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedVectorAnimation or org::allbinary::animation::AdjustedVectorAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedVectorAnimation;
        $jci_AdjustedVectorAnimation = True;
        org::allbinary::animation::VectorAnimation.jclinit;
    }

    method initFields_AdjustedVectorAnimation() {
        self;
    }
    method jinit_AdjustedVectorAnimation_5($currentPoints is copy, $basicColor is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
        self.initFields_AdjustedVectorAnimation();
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::VectorAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::AdjustedVectorAnimation', org::allbinary::animation::AdjustedVectorAnimation);

