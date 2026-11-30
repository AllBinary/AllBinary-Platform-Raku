# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation;
my $jci_AllBinaryAdjustedSpriteRotationAnimation;

class org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation is org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AllBinaryAdjustedSpriteRotationAnimation or org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryAdjustedSpriteRotationAnimation;
        $jci_AllBinaryAdjustedSpriteRotationAnimation = True;
        org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation.jclinit;
    }

    method initFields_AllBinaryAdjustedSpriteRotationAnimation() {
        self;
    }
    method jinit_AllBinaryAdjustedSpriteRotationAnimation_5($sprite is copy, $image is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_AllBinarySpriteRotationAnimation_3($sprite, $image, $animationBehavior);
        self.initFields_AllBinaryAdjustedSpriteRotationAnimation();
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method paintXY_3($g is copy, $x is copy, $y is copy) {
        self.jf_sprite.setPosition_2(JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
        self.paint_1($g);
    }
}


JR.register('org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation', org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation);

