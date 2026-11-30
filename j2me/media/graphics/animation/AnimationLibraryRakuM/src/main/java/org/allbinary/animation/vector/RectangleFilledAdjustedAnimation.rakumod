# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::vector::RectangleFilledAnimation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_RectangleFilledAdjustedAnimation;

class org::allbinary::animation::vector::RectangleFilledAdjustedAnimation is org::allbinary::animation::vector::RectangleFilledAnimation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_offsetX is rw = 0;
    has $.jf_offsetY is rw = 0;

    submethod TWEAK() { $jci_RectangleFilledAdjustedAnimation or org::allbinary::animation::vector::RectangleFilledAdjustedAnimation.jclinit; }

    method jclinit() {
        return if $jci_RectangleFilledAdjustedAnimation;
        $jci_RectangleFilledAdjustedAnimation = True;
        org::allbinary::animation::vector::RectangleFilledAnimation.jclinit;
    }

    method initFields_RectangleFilledAdjustedAnimation() {
        self;
    }
    method jinit_RectangleFilledAdjustedAnimation_5($width is copy, $height is copy, $offsetX is copy, $offsetY is copy, $basicColor is copy) {
        self.jinit_RectangleFilledAnimation_3($width, $height, $basicColor);
        self.initFields_RectangleFilledAdjustedAnimation();
        $!jf_offsetX = $offsetX;
        $!jf_offsetY = $offsetY;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        self.org::allbinary::animation::vector::RectangleFilledAnimation::paintXY_3($graphics, JR.i32($x + $!jf_offsetX), JR.i32($y + $!jf_offsetY));
    }
    method setOffsetX_1($offsetX is copy) {
        $!jf_offsetX = $offsetX;
    }
    method setOffsetY_1($offsetY is copy) {
        $!jf_offsetY = $offsetY;
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::vector::RectangleFilledAnimation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::vector::RectangleFilledAnimation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::RectangleFilledAdjustedAnimation', org::allbinary::animation::vector::RectangleFilledAdjustedAnimation);

