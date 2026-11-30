# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_ImageAnimation;

class org::allbinary::animation::image::ImageAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_image is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageAnimation or org::allbinary::animation::image::ImageAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageAnimation;
        $jci_ImageAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_ImageAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_ImageAnimation_2($image is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_ImageAnimation();
        $!jf_image = $image;
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method nextFrame_0() {
    }
    method previousFrame_0() {
    }
    method setFrame_1($index is copy) {
    }
    method getFrame_0() {
        return 0;
    }
    method getSize_0() {
        return 1;
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawImage_4($!jf_image, $x, $y, $!jf_anchor);
    }
    method getImage_0() {
        return $!jf_image;
    }
    method close_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
    method finalize_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
}


JR.register('org::allbinary::animation::image::ImageAnimation', org::allbinary::animation::image::ImageAnimation);

