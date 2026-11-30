# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_TweenedImageAnimation;

class org::allbinary::animation::image::TweenedImageAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_image is rw = Any;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_totalFrames is rw = 0;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_TweenedImageAnimation or org::allbinary::animation::image::TweenedImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_TweenedImageAnimation;
        $jci_TweenedImageAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_TweenedImageAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_TweenedImageAnimation_5($image is copy, $dx is copy, $dy is copy, $totalFrames is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_TweenedImageAnimation();
        $!jf_image = $image;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        $!jf_totalFrames = $totalFrames;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_totalFrames);
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method nextFrame_0() {
        $!jf_circularIndexUtil.next_0();
    }
    method previousFrame_0() {
        $!jf_circularIndexUtil.previous_0();
    }
    method setFrame_1($index is copy) {
        $!jf_circularIndexUtil.setIndex_1($index);
    }
    method getFrame_0() {
        return $!jf_circularIndexUtil.getIndex_0();
    }
    method getSize_0() {
        return $!jf_totalFrames;
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        my $frame = self.getFrame_0();
        my $currentX = JR.i32($!jf_dx * $frame);
        my $currentY = JR.i32($!jf_dy * $frame);
        $graphics.drawImage_4($!jf_image, JR.i32($x + $currentX), JR.i32($y + $currentY), $!jf_anchor);
    }
    method close_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
    method finalize_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
}


JR.register('org::allbinary::animation::image::TweenedImageAnimation', org::allbinary::animation::image::TweenedImageAnimation);

