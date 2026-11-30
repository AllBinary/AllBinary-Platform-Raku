# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageSegmentAnimation;
my $jci_LeftToRightImageAnimation;

class org::allbinary::animation::image::LeftToRightImageAnimation is org::allbinary::animation::image::ImageSegmentAnimation {
    has $.jf_currentWidth is rw = 0;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_LeftToRightImageAnimation or org::allbinary::animation::image::LeftToRightImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_LeftToRightImageAnimation;
        $jci_LeftToRightImageAnimation = True;
        org::allbinary::animation::image::ImageSegmentAnimation.jclinit;
    }

    method initFields_LeftToRightImageAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_LeftToRightImageAnimation_3($image is copy, $sequenceArray is copy, $animationBehavior is copy) {
        self.jinit_ImageSegmentAnimation_3($image, $sequenceArray, $animationBehavior);
        self.initFields_LeftToRightImageAnimation();
        $!jf_currentWidth = 0;
        if ((JR.same(self.getSequence_0()[0], JR.i32(-1)))) {
            self.setFrame_1(JR.i32(self.getSize_0() - 1));
        }
        self;
    }
    method nextFrame_0() {
        if ((JR.same(self.getSequence_0()[0], JR.i32(-1)))) {
            self.org::allbinary::animation::image::ImageSegmentAnimation::previousFrame_0();
        } else {
            self.org::allbinary::animation::image::ImageSegmentAnimation::nextFrame_0();
        }
        self.update_0();
    }
    method previousFrame_0() {
        if ((JR.same(self.getSequence_0()[0], JR.i32(-1)))) {
            self.org::allbinary::animation::image::ImageSegmentAnimation::nextFrame_0();
        } else {
            self.org::allbinary::animation::image::ImageSegmentAnimation::previousFrame_0();
        }
        self.update_0();
    }
    method setFrame_1($index is copy) {
        self.org::allbinary::animation::image::ImageSegmentAnimation::setFrame_1($index);
        self.update_0();
    }
    method update_0() {
        $!jf_currentWidth = JR.idiv(JR.i32(self.getDrawWidth_0() * self.getFrame_0()), self.getSize_0());
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawRegion_9(self.getImage_0(), self.getStartX_0(), self.getStartY_0(), $!jf_currentWidth, self.getDrawHeight_0(), JR.c('javax::microedition::lcdui::game::Sprite').jsget_TRANS_NONE, $x, $y, $!jf_anchor);
    }
}


JR.register('org::allbinary::animation::image::LeftToRightImageAnimation', org::allbinary::animation::image::LeftToRightImageAnimation);

