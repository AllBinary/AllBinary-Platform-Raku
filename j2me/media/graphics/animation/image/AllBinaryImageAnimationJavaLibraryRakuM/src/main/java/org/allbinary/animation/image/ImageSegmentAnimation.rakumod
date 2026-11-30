# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageAnimation;
my $jci_ImageSegmentAnimation;

class org::allbinary::animation::image::ImageSegmentAnimation is org::allbinary::animation::image::ImageAnimation {
    has $.jf_startX is rw = 0;
    has $.jf_startY is rw = 0;
    has $.jf_drawWidth is rw = 0;
    has $.jf_drawHeight is rw = 0;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_sequenceArray is rw = Any;

    submethod TWEAK() { $jci_ImageSegmentAnimation or org::allbinary::animation::image::ImageSegmentAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageSegmentAnimation;
        $jci_ImageSegmentAnimation = True;
        org::allbinary::animation::image::ImageAnimation.jclinit;
    }

    method initFields_ImageSegmentAnimation() {
        self;
    }
    method jinit_ImageSegmentAnimation_3($image is copy, $sequenceArray is copy, $animationBehavior is copy) {
        self.jinit_ImageAnimation_2($image, $animationBehavior);
        self.initFields_ImageSegmentAnimation();
        $!jf_startX = 0;
        $!jf_startY = 0;
        $!jf_drawWidth = self.getImage_0().getWidth_0();
        $!jf_drawHeight = self.getImage_0().getHeight_0();
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_drawHeight);
        $!jf_sequenceArray = $sequenceArray;
        self;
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
        return $!jf_circularIndexUtil.getSize_0();
    }
    method setSequence_1($sequenceArray is copy) {
        $!jf_sequenceArray = $sequenceArray;
    }
    method getSequence_0() {
        return $!jf_sequenceArray;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
    method getStartX_0() {
        return $!jf_startX;
    }
    method setStartX_1($startX is copy) {
        $!jf_startX = $startX;
    }
    method getStartY_0() {
        return $!jf_startY;
    }
    method setStartY_1($startY is copy) {
        $!jf_startY = $startY;
    }
    method getDrawWidth_0() {
        return $!jf_drawWidth;
    }
    method setDrawWidth_1($drawWidth is copy) {
        $!jf_drawWidth = $drawWidth;
    }
    method getDrawHeight_0() {
        return $!jf_drawHeight;
    }
    method setDrawHeight_1($drawHeight is copy) {
        $!jf_drawHeight = $drawHeight;
    }
}


JR.register('org::allbinary::animation::image::ImageSegmentAnimation', org::allbinary::animation::image::ImageSegmentAnimation);

