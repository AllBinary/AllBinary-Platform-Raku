# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageSegmentAnimation;
my $jci_RightToLeftImageAnimation;

class org::allbinary::animation::image::RightToLeftImageAnimation is org::allbinary::animation::image::ImageSegmentAnimation {
    has $.jf_startWidth is rw = 0;
    has $.jf_currentWidth is rw = 0;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_RightToLeftImageAnimation or org::allbinary::animation::image::RightToLeftImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_RightToLeftImageAnimation;
        $jci_RightToLeftImageAnimation = True;
        org::allbinary::animation::image::ImageSegmentAnimation.jclinit;
    }

    method initFields_RightToLeftImageAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_RightToLeftImageAnimation_2($image is copy, $animationBehavior is copy) {
        self.jinit_ImageSegmentAnimation_3($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $animationBehavior);
        self.initFields_RightToLeftImageAnimation();
        self.setFrame_1(JR.i32(self.getSize_0() - 1));
        self;
    }
    method nextFrame_0() {
        self.org::allbinary::animation::image::ImageSegmentAnimation::previousFrame_0();
        self.update_0();
    }
    method previousFrame_0() {
        self.org::allbinary::animation::image::ImageSegmentAnimation::nextFrame_0();
        self.update_0();
    }
    method setFrame_1($index is copy) {
        self.org::allbinary::animation::image::ImageSegmentAnimation::setFrame_1($index);
        self.update_0();
    }
    method update_0() {
        $!jf_startWidth = JR.idiv(JR.i32(self.getDrawWidth_0() * self.getFrame_0()), self.getSize_0());
        $!jf_currentWidth = JR.i32(self.getDrawWidth_0() - $!jf_startWidth);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawRegion_9(self.getImage_0(), $!jf_startWidth, self.getStartY_0(), $!jf_currentWidth, self.getDrawHeight_0(), JR.c('javax::microedition::lcdui::game::Sprite').jsget_TRANS_NONE, JR.i32($x + $!jf_startWidth), $y, $!jf_anchor);
    }
}


JR.register('org::allbinary::animation::image::RightToLeftImageAnimation', org::allbinary::animation::image::RightToLeftImageAnimation);

