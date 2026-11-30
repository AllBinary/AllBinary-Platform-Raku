# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::sprite::SpriteIndexedAnimation;
my $jci_AdjustedSpriteIndexedAnimation;

class org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation is org::allbinary::animation::image::sprite::SpriteIndexedAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustedSpriteIndexedAnimation or org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustedSpriteIndexedAnimation;
        $jci_AdjustedSpriteIndexedAnimation = True;
        org::allbinary::animation::image::sprite::SpriteIndexedAnimation.jclinit;
    }

    method initFields_AdjustedSpriteIndexedAnimation() {
        self;
    }
    method jinit_AdjustedSpriteIndexedAnimation_6($sprite is copy, $image is copy, $basicColorArray is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_SpriteIndexedAnimation_4($sprite, $image, $basicColorArray, $animationBehavior);
        self.initFields_AdjustedSpriteIndexedAnimation();
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method paintFrame_4($graphics is copy, $frame is copy, $x is copy, $y is copy) {
        self.setFrame_1($frame);
        self.jf_sprite.setPosition_2(JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
        self.org::allbinary::animation::image::sprite::SpriteIndexedAnimation::paint_1($graphics);
    }
    method paintXY_3($g is copy, $x is copy, $y is copy) {
        self.jf_sprite.setPosition_2(JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
        self.org::allbinary::animation::image::sprite::SpriteIndexedAnimation::paint_1($g);
    }
    method paint_1($g is copy) {
        self.jf_sprite.setPosition_2($!jf_dx, $!jf_dy);
        self.org::allbinary::animation::image::sprite::SpriteIndexedAnimation::paint_1($g);
    }
}


JR.register('org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation', org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation);

