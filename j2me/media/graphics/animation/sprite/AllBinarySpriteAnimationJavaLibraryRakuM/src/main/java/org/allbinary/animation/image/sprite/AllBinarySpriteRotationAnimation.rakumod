# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation;
my $jci_AllBinarySpriteRotationAnimation;

class org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation is org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation {

    submethod TWEAK() { $jci_AllBinarySpriteRotationAnimation or org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinarySpriteRotationAnimation;
        $jci_AllBinarySpriteRotationAnimation = True;
        org::allbinary::animation::image::sprite::HackRotationSpriteIndexedAnimation.jclinit;
    }

    method initFields_AllBinarySpriteRotationAnimation() {
        self;
    }
    method jinit_AllBinarySpriteRotationAnimation_3($sprite is copy, $image is copy, $animationBehavior is copy) {
        self.jinit_HackRotationSpriteIndexedAnimation_4($sprite, $image, JR.c('org::allbinary::math::AngleInfo').getInstance_1(JR.i16((JR.idiv(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, $sprite.getRawFrameCount_0())))), $animationBehavior);
        self.initFields_AllBinarySpriteRotationAnimation();
        self.jf_angleInfo.adjustAngle_1(self.jf_sprite.getFrame_0());
        self;
    }
    method nextRotation_0() {
        self.jf_sprite.nextFrame_0();
        self.jf_angleInfo.adjustAngle_1(self.jf_sprite.getFrame_0());
    }
    method previousRotation_0() {
        self.jf_sprite.prevFrame_0();
        self.jf_angleInfo.adjustAngle_1(self.jf_sprite.getFrame_0());
    }
    method setFrameByDirection_1($direction is copy) {
        my $angle = self.jf_directionUtil.getFrameAngle_1($direction);
        self.adjustFrameToAngle_1($angle);
    }
    method setFrameToAngle_1($angle is copy) {
        self.adjustFrameToAngle_1($angle);
    }
    method setFrame_1($index is copy) {
        self.jf_sprite.setFrame_1($index);
        self.jf_angleInfo.adjustAngle_1(self.getFrame_0());
    }
    method adjustFrameToAngle_1($angle is copy) {
        self.adjustFrame_1($angle.getValue_0());
    }
    method adjustFrame_1($angle is copy) {
        self.setFrame_1(self.jf_frameUtil.getFrameForAngle_2($angle, self.jf_angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0()));
    }
}


JR.register('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation', org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation);

