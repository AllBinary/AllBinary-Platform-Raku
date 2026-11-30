# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_RectangleFilledAnimation;

class org::allbinary::animation::vector::RectangleFilledAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_widthP is rw = 0;
    has $.jf_heightP is rw = 0;

    submethod TWEAK() { $jci_RectangleFilledAnimation or org::allbinary::animation::vector::RectangleFilledAnimation.jclinit; }

    method jclinit() {
        return if $jci_RectangleFilledAnimation;
        $jci_RectangleFilledAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_RectangleFilledAnimation() {
        self;
    }
    method jinit_RectangleFilledAnimation_3($width is copy, $height is copy, $basicColor is copy) {
        self.jinit_Animation_0();
        self.initFields_RectangleFilledAnimation();
        $!jf_widthP = $width;
        $!jf_heightP = $height;
        self.setBasicColorP_1($basicColor);
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.fillRect_4($x, $y, $!jf_widthP, $!jf_heightP);
    }
    method setWidth_1($width is copy) {
        $!jf_widthP = $width;
    }
    method setHeight_1($height is copy) {
        $!jf_heightP = $height;
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::Animation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::Animation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::RectangleFilledAnimation', org::allbinary::animation::vector::RectangleFilledAnimation);

