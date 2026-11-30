# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_ImageArrayAnimation;

class org::allbinary::animation::image::ImageArrayAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_imageArray is rw = Any;
    has $.jf_totalFrames is rw = 0;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageArrayAnimation or org::allbinary::animation::image::ImageArrayAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayAnimation;
        $jci_ImageArrayAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_ImageArrayAnimation() {
        $!jf_imageArray = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').jsget_NULL_CIRCULAR_INDEX_UTIL;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_ImageArrayAnimation_2($imageArray is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_ImageArrayAnimation();
        self.setImageArray_1($imageArray);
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
    method getImage_1($index is copy) {
        return $!jf_imageArray[$index];
    }
    method getImageArray_0() {
        return $!jf_imageArray;
    }
    method setImageArray_1($imageArray is copy) {
        $!jf_imageArray = $imageArray;
        $!jf_totalFrames = $imageArray.elems;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_totalFrames);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawImage_4($!jf_imageArray[$!jf_circularIndexUtil.getIndex_0()], $x, $y, $!jf_anchor);
    }
}


JR.register('org::allbinary::animation::image::ImageArrayAnimation', org::allbinary::animation::image::ImageArrayAnimation);

