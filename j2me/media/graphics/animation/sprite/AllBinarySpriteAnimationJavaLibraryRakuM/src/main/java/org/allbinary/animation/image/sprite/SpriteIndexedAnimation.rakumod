# Generated Code Do Not Modify
# package org.allbinary.animation.image.sprite
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::graphics::color::ColorCompositeInterface;
my $jci_SpriteIndexedAnimation;

class org::allbinary::animation::image::sprite::SpriteIndexedAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::graphics::color::ColorCompositeInterface {
    has $.jf_sprite is rw = Any;
    has $.jf_image is rw = Any;
    has $.jf_basicColorArray is rw = Any;

    submethod TWEAK() { $jci_SpriteIndexedAnimation or org::allbinary::animation::image::sprite::SpriteIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_SpriteIndexedAnimation;
        $jci_SpriteIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_SpriteIndexedAnimation() {
        self;
    }
    method jinit_SpriteIndexedAnimation_4($sprite is copy, $image is copy, $basicColorArray is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_SpriteIndexedAnimation();
        $!jf_sprite = $sprite;
        $!jf_image = $image;
        $!jf_basicColorArray = $basicColorArray;
        if ((($!jf_basicColorArray.elems != 0) && (self.getSize_0() != $!jf_basicColorArray.elems))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL).appendint_1(self.getSize_0()).append_1('!=').appendint_1($!jf_basicColorArray.elems).toString_0()));
        }
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        {
            my $index = 0;
            loop (; ($index < $!jf_basicColorArray.elems); JR.inc('INT', $index, 1)) {
            if ((JR.same($basicColor, $!jf_basicColorArray[$index]))) {
                self.setFrame_1($index);
                last;
            }
        }
        }
    }
    method getBasicColorP_0() {
        if (($!jf_basicColorArray.elems < self.getFrame_0())) {
            return $!jf_basicColorArray[self.getFrame_0()];
        } else {
            return JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        }
    }
    method paintFrame_4($graphics is copy, $frame is copy, $x is copy, $y is copy) {
        self.setFrame_1($frame);
        $!jf_sprite.setPosition_2($x, $y);
        $!jf_sprite.paint_1($graphics);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_sprite.setPosition_2($x, $y);
        $!jf_sprite.paint_1($graphics);
    }
    method paint_1($graphics is copy) {
        $!jf_sprite.paint_1($graphics);
    }
    method nextFrame_0() {
        $!jf_sprite.nextFrame_0();
    }
    method previousFrame_0() {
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
    method isLastFrame_0() {
        if ((JR.same($!jf_sprite.getFrame_0(), JR.i32(self.getSize_0() - 1)))) {
            return True;
        } else {
            return False;
        }
    }
    method getLastFrame_0() {
        return self.getSize_0();
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method close_0() {
    }
    method finalize_0() {
    }
}


JR.register('org::allbinary::animation::image::sprite::SpriteIndexedAnimation', org::allbinary::animation::image::sprite::SpriteIndexedAnimation);

