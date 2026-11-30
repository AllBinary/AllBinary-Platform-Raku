# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
my $jci_ImageBaseRotationAnimation;

class org::allbinary::animation::image::ImageBaseRotationAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_image is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageBaseRotationAnimation or org::allbinary::animation::image::ImageBaseRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageBaseRotationAnimation;
        $jci_ImageBaseRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_ImageBaseRotationAnimation() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_ImageBaseRotationAnimation_4($image is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3($angleInfo, JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.idiv($totalAngle, $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior);
        self.initFields_ImageBaseRotationAnimation();
        $!jf_image = $image;
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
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
    method getWidth_0() {
        return $!jf_image.getWidth_0();
    }
    method getHeight_0() {
        return $!jf_image.getHeight_0();
    }
    method close_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
    method finalize_0() {
        JR.c('org::allbinary::DisposalUtil').getInstance_0().disposeImage_1($!jf_image);
    }
}


JR.register('org::allbinary::animation::image::ImageBaseRotationAnimation', org::allbinary::animation::image::ImageBaseRotationAnimation);

