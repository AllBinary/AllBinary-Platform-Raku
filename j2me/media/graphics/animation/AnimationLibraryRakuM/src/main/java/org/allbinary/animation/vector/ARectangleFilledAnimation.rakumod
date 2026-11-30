# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::vector::RectangleFilledAnimation;
my $jci_ARectangleFilledAnimation;

class org::allbinary::animation::vector::ARectangleFilledAnimation is org::allbinary::animation::vector::RectangleFilledAnimation {
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;

    submethod TWEAK() { $jci_ARectangleFilledAnimation or org::allbinary::animation::vector::ARectangleFilledAnimation.jclinit; }

    method jclinit() {
        return if $jci_ARectangleFilledAnimation;
        $jci_ARectangleFilledAnimation = True;
        org::allbinary::animation::vector::RectangleFilledAnimation.jclinit;
    }

    method initFields_ARectangleFilledAnimation() {
        self;
    }
    method jinit_ARectangleFilledAnimation_0() {
        self.jinit_RectangleFilledAnimation_3(0, 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK);
        self.initFields_ARectangleFilledAnimation();
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $unusedX is copy, $unusedY is copy) {
        self.org::allbinary::animation::vector::RectangleFilledAnimation::paintXY_3($graphics, $!jf_x, $!jf_y);
    }
}


JR.register('org::allbinary::animation::vector::ARectangleFilledAnimation', org::allbinary::animation::vector::ARectangleFilledAnimation);

