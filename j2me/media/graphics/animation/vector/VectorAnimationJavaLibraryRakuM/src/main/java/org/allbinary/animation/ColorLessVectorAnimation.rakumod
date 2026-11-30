# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::VectorAnimation;
my $jci_ColorLessVectorAnimation;

class org::allbinary::animation::ColorLessVectorAnimation is org::allbinary::animation::VectorAnimation {

    submethod TWEAK() { $jci_ColorLessVectorAnimation or org::allbinary::animation::ColorLessVectorAnimation.jclinit; }

    method jclinit() {
        return if $jci_ColorLessVectorAnimation;
        $jci_ColorLessVectorAnimation = True;
        org::allbinary::animation::VectorAnimation.jclinit;
    }

    method initFields_ColorLessVectorAnimation() {
        self;
    }
    method jinit_ColorLessVectorAnimation_2($currentPoints is copy, $animationBehavior is copy) {
        self.jinit_VectorAnimation_3($currentPoints, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE, $animationBehavior);
        self.initFields_ColorLessVectorAnimation();
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.paintVectors_3($graphics, $x, $y);
    }
}


JR.register('org::allbinary::animation::ColorLessVectorAnimation', org::allbinary::animation::ColorLessVectorAnimation);

