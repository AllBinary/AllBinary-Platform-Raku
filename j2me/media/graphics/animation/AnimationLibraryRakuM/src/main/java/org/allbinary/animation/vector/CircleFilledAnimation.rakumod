# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_CircleFilledAnimation;

class org::allbinary::animation::vector::CircleFilledAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_CircleFilledAnimation or org::allbinary::animation::vector::CircleFilledAnimation.jclinit; }

    method jclinit() {
        return if $jci_CircleFilledAnimation;
        $jci_CircleFilledAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_CircleFilledAnimation() {
        self;
    }
    method jinit_CircleFilledAnimation_3($width is copy, $height is copy, $basicColor is copy) {
        self.jinit_Animation_0();
        self.initFields_CircleFilledAnimation();
        $!jf_width = $width;
        $!jf_height = $height;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.fillRect_4($x, $y, $!jf_width, $!jf_height);
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::Animation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::Animation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::CircleFilledAnimation', org::allbinary::animation::vector::CircleFilledAnimation);

