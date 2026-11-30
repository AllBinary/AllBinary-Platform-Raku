# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageSegmentAnimation;
my $jci_BottomToTopImageAnimation;

class org::allbinary::animation::image::BottomToTopImageAnimation is org::allbinary::animation::image::ImageSegmentAnimation {
    has $.jf_startHeight is rw = 0;
    has $.jf_currentHeight is rw = 0;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_BottomToTopImageAnimation or org::allbinary::animation::image::BottomToTopImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_BottomToTopImageAnimation;
        $jci_BottomToTopImageAnimation = True;
        org::allbinary::animation::image::ImageSegmentAnimation.jclinit;
    }

    method initFields_BottomToTopImageAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_BottomToTopImageAnimation_2($image is copy, $animationBehavior is copy) {
        self.jinit_ImageSegmentAnimation_3($image, JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0(), $animationBehavior);
        self.initFields_BottomToTopImageAnimation();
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
        $!jf_startHeight = JR.idiv(JR.i32(self.getDrawHeight_0() * self.getFrame_0()), self.getSize_0());
        $!jf_currentHeight = JR.i32(self.getDrawHeight_0() - $!jf_startHeight);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawRegion_9(self.getImage_0(), self.getStartX_0(), $!jf_startHeight, self.getDrawWidth_0(), $!jf_currentHeight, JR.c('javax::microedition::lcdui::game::Sprite').jsget_TRANS_NONE, $x, JR.i32($y + $!jf_startHeight), $!jf_anchor);
    }
}


JR.register('org::allbinary::animation::image::BottomToTopImageAnimation', org::allbinary::animation::image::BottomToTopImageAnimation);

