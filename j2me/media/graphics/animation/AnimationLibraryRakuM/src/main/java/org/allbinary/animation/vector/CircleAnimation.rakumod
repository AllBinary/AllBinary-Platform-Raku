# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_CircleAnimation;

class org::allbinary::animation::vector::CircleAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_TOTAL_ANGLE is rw = 0;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_CircleAnimation or org::allbinary::animation::vector::CircleAnimation.jclinit; }

    method jclinit() {
        return if $jci_CircleAnimation;
        $jci_CircleAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_CircleAnimation() {
        $!jf_TOTAL_ANGLE = JR.d2i(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE);
        self;
    }
    method jinit_CircleAnimation_3($width is copy, $height is copy, $basicColor is copy) {
        self.jinit_Animation_0();
        self.initFields_CircleAnimation();
        $!jf_width = $width;
        $!jf_height = $height;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.drawArc_6($x, $y, $!jf_width, $!jf_height, 0, $!jf_TOTAL_ANGLE);
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::Animation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::Animation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::CircleAnimation', org::allbinary::animation::vector::CircleAnimation);

