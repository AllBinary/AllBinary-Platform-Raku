# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
my $jci_HackRotationSpriteIndexedAnimation;

class org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_sprite is rw = Any;
    has $.jf_image is rw = Any;

    submethod TWEAK() { $jci_HackRotationSpriteIndexedAnimation or org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_HackRotationSpriteIndexedAnimation;
        $jci_HackRotationSpriteIndexedAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_HackRotationSpriteIndexedAnimation() {
        self;
    }
    method jinit_HackRotationSpriteIndexedAnimation_4($sprite is copy, $image is copy, $angleInfo is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3($angleInfo, JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.idiv(360, $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior);
        self.initFields_HackRotationSpriteIndexedAnimation();
        $!jf_sprite = $sprite;
        $!jf_image = $image;
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method paintFrame_4($g is copy, $frame is copy, $x is copy, $y is copy) {
        self.setFrame_1($frame);
        self.paintXY_3($g, $x, $y);
    }
    method paintXY_3($g is copy, $x is copy, $y is copy) {
        $!jf_sprite.setPosition_2($x, $y);
        self.paint_1($g);
    }
    method paint_1($g is copy) {
        $!jf_sprite.paint_1($g);
    }
    method nextRotation_0() {
        $!jf_sprite.nextFrame_0();
    }
    method previousRotation_0() {
        $!jf_sprite.prevFrame_0();
    }
    method getSize_0() {
        return $!jf_sprite.getRawFrameCount_0();
    }
    method setFrame_1($frame is copy) {
        $!jf_sprite.setFrame_1($frame);
    }
    method getFrame_0() {
        return $!jf_sprite.getFrame_0();
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
}


JR.register('org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation', org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation);

