# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
my $jci_ImageArrayBaseRotationAnimation;

class org::allbinary::animation::image::ImageArrayBaseRotationAnimation is org::allbinary::animation::RotationAnimation {
    has $.jf_imageModifierUtil is rw = Any;
    has $.jf_originalImageArray is rw = Any;
    has $.jf_imageArray is rw = Any;
    has $.jf_currentImage is rw = Any;
    has $.jf_totalFrames is rw = 0;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageArrayBaseRotationAnimation or org::allbinary::animation::image::ImageArrayBaseRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageArrayBaseRotationAnimation;
        $jci_ImageArrayBaseRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_ImageArrayBaseRotationAnimation() {
        $!jf_imageModifierUtil = JR.c('org::allbinary::media::image::ImageModifierUtil').getInstanceOrCreate_0();
        $!jf_imageArray = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE_ARRAY;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_ImageArrayBaseRotationAnimation_3($originalImageArray is copy, $angleInfo is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3($angleInfo, JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.idiv(360, $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior);
        self.initFields_ImageArrayBaseRotationAnimation();
        $!jf_originalImageArray = $originalImageArray;
        self.setImageArray_1($!jf_imageModifierUtil.getImageArray_1($originalImageArray));
        $!jf_currentImage = $!jf_imageArray[self.jf_circularIndexUtil.getIndex_0()];
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method setAlpha_1($alpha is copy) {
        if ((!JR.same(self.jf_alphaP, $alpha))) {
            self.org::allbinary::animation::RotationAnimation::setAlpha_1($alpha);
            $!jf_imageModifierUtil.reset_0();
            my $index = self.jf_circularIndexUtil.getIndex_0();
            $!jf_imageModifierUtil.setAlpha_4($!jf_originalImageArray[$index], $!jf_imageArray[$index], $index, self.jf_alphaP);
        }
    }
    method nextRotation_0() {
        self.org::allbinary::animation::RotationAnimation::nextRotation_0();
        my $index = self.jf_circularIndexUtil.getIndex_0();
        $!jf_imageModifierUtil.setAlpha_4($!jf_originalImageArray[$index], $!jf_imageArray[$index], $index, self.jf_alphaP);
        $!jf_currentImage = $!jf_imageArray[$index];
    }
    method previousRotation_0() {
        self.org::allbinary::animation::RotationAnimation::previousRotation_0();
        my $index = self.jf_circularIndexUtil.getIndex_0();
        $!jf_imageModifierUtil.setAlpha_4($!jf_originalImageArray[$index], $!jf_imageArray[$index], $index, self.jf_alphaP);
        $!jf_currentImage = $!jf_imageArray[$index];
    }
    method setFrame_1($index2 is copy) {
        self.org::allbinary::animation::RotationAnimation::setFrame_1($index2);
        my $index = self.jf_circularIndexUtil.getIndex_0();
        $!jf_imageModifierUtil.setAlpha_4($!jf_originalImageArray[$index], $!jf_imageArray[$index], $index, self.jf_alphaP);
        $!jf_currentImage = $!jf_imageArray[$index];
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method setImageArray_1($imageArray is copy) {
        $!jf_imageArray = $imageArray;
        $!jf_totalFrames = $imageArray.elems;
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_totalFrames);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawImage_4($!jf_currentImage, $x, $y, $!jf_anchor);
    }
    method close_0() {
        my $disposalUtil = JR.c('org::allbinary::DisposalUtil').getInstance_0();
        my $size2 = $!jf_imageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_imageArray[$index]);
        }
        }
        my $size = $!jf_originalImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_originalImageArray[$index]);
        }
        }
        $disposalUtil.disposeImage_1($!jf_currentImage);
    }
    method finalize_0() {
        my $disposalUtil = JR.c('org::allbinary::DisposalUtil').getInstance_0();
        my $size2 = $!jf_imageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_imageArray[$index]);
        }
        }
        my $size = $!jf_originalImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_originalImageArray[$index]);
        }
        }
        $disposalUtil.disposeImage_1($!jf_currentImage);
    }
}


JR.register('org::allbinary::animation::image::ImageArrayBaseRotationAnimation', org::allbinary::animation::image::ImageArrayBaseRotationAnimation);

