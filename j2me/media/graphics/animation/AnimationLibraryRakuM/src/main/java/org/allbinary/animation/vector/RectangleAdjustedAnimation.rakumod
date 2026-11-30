# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_RectangleAdjustedAnimation;

class org::allbinary::animation::vector::RectangleAdjustedAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_offsetX is rw = 0;
    has $.jf_offsetY is rw = 0;

    submethod TWEAK() { $jci_RectangleAdjustedAnimation or org::allbinary::animation::vector::RectangleAdjustedAnimation.jclinit; }

    method jclinit() {
        return if $jci_RectangleAdjustedAnimation;
        $jci_RectangleAdjustedAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_RectangleAdjustedAnimation() {
        self;
    }
    method jinit_RectangleAdjustedAnimation_5($width is copy, $height is copy, $offsetX is copy, $offsetY is copy, $basicColor is copy) {
        self.jinit_Animation_0();
        self.initFields_RectangleAdjustedAnimation();
        $!jf_width = $width;
        $!jf_height = $height;
        $!jf_offsetX = $offsetX;
        $!jf_offsetY = $offsetY;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.drawRect_4(JR.i32($x + $!jf_offsetX), JR.i32($y + $!jf_offsetY), $!jf_width, $!jf_height);
    }
    method setWidth_1($width is copy) {
        $!jf_width = $width;
    }
    method setHeight_1($height is copy) {
        $!jf_height = $height;
    }
    method setOffsetX_1($offsetX is copy) {
        $!jf_offsetX = $offsetX;
    }
    method setOffsetY_1($offsetY is copy) {
        $!jf_offsetY = $offsetY;
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::Animation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::Animation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::RectangleAdjustedAnimation', org::allbinary::animation::vector::RectangleAdjustedAnimation);

