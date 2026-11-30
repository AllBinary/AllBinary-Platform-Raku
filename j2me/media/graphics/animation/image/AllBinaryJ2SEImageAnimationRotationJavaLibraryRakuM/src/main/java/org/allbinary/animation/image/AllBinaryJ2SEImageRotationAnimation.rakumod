# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageBaseRotationAnimation;
my $jci_AllBinaryJ2SEImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation is org::allbinary::animation::image::ImageBaseRotationAnimation {
    has $.jf_imageRotationUtil is rw = Any;
    has $.jf_imageModifierUtil is rw = Any;
    has $.jf_realOriginalImage is rw = Any;
    has $.jf_originalImageArray is rw = Any;
    has $.jf_twoImages is rw = Any;
    has $.jf_imageToShow is rw = Any;
    has $.jf_bufferedImageIndex is rw = 0;
    has $.jf_lastScaleX is rw = 0e0;
    has $.jf_lastScaleY is rw = 0e0;
    has $.jf_scaleX is rw = 0e0;
    has $.jf_scaleY is rw = 0e0;
    has $.jf_maxScaleX is rw = 0e0;
    has $.jf_maxScaleY is rw = 0e0;
    has $.jf_alphaProcessor is rw = Any;
    has $.jf_setColorProcessor is rw = Any;
    has $.jf_changeColorProcessor is rw = Any;
    has $.jf_scaleProcessor is rw = Any;

    submethod TWEAK() { $jci_AllBinaryJ2SEImageRotationAnimation or org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryJ2SEImageRotationAnimation;
        $jci_AllBinaryJ2SEImageRotationAnimation = True;
        org::allbinary::animation::image::ImageBaseRotationAnimation.jclinit;
    }

    method initFields_AllBinaryJ2SEImageRotationAnimation() {
        $!jf_imageRotationUtil = JR.c('org::allbinary::media::image::ImageRotationUtil').getInstance_0();
        $!jf_imageModifierUtil = JR.c('org::allbinary::media::image::ImageModifierUtil').getInstanceOrCreate_0();
        $!jf_originalImageArray = JR.newArray(1, Any);
        $!jf_twoImages = JR.newArray(2, Any);
        $!jf_lastScaleX = JR.f32(1.0e0);
        $!jf_lastScaleY = JR.f32(1.0e0);
        $!jf_scaleX = JR.f32(1.0e0);
        $!jf_scaleY = JR.f32(1.0e0);
        $!jf_alphaProcessor = JR.c('org::allbinary::animation::image::ModifierBaseProcessor').getInstance_0();
        $!jf_setColorProcessor = JR.c('org::allbinary::animation::image::ModifierBaseProcessor').getInstance_0();
        $!jf_changeColorProcessor = JR.c('org::allbinary::animation::image::ModifierBaseProcessor').getInstance_0();
        $!jf_scaleProcessor = JR.c('org::allbinary::animation::image::ScaleProcessor').getInstance_0();
        self;
    }
    method jinit_AllBinaryJ2SEImageRotationAnimation_5($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        self.jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryJ2SEImageRotationAnimation();
        $!jf_realOriginalImage = $originalImage;
        $!jf_originalImageArray[0] = $originalImage;
        $!jf_imageToShow = $image;
        $!jf_twoImages[0] = $image;
        $!jf_twoImages[1] = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImageForRotation_1($image);
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getBasicColorP_0()).defined) || (self.getBasicColorP_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setBasicColorP_1($basicColor);
        if ($changed) {
            $!jf_setColorProcessor = JR.c('org::allbinary::animation::image::SetColorProcessor').getInstance_0();
            self.updateImage_0();
        }
    }
    method changeBasicColor_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getChangeBasicColor_0()).defined) || (self.getChangeBasicColor_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::changeBasicColor_1($basicColor);
        if ($changed) {
            $!jf_changeColorProcessor = JR.c('org::allbinary::animation::image::ChangeColorProcessor').getInstance_0();
            self.updateImage_0();
        }
    }
    method setAlpha_1($alpha is copy) {
        my $changed = False;
        if ((!JR.same(self.jf_alphaP, $alpha))) {
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setAlpha_1($alpha);
        if ($changed) {
            $!jf_alphaProcessor = JR.c('org::allbinary::animation::image::AlphaProcessor').getInstance_0();
            self.updateImage_0();
        }
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
        $!jf_scaleX = $scaleX;
        $!jf_scaleY = $scaleY;
        if ((($!jf_scaleX != $!jf_lastScaleX) || ($!jf_scaleY != $!jf_lastScaleY))) {
            $!jf_scaleProcessor.update_8($!jf_realOriginalImage, $!jf_originalImageArray, $!jf_twoImages, $!jf_bufferedImageIndex, $!jf_scaleX, $!jf_scaleY, $!jf_maxScaleX, $!jf_maxScaleY);
            self.updateImage_0();
        }
        $!jf_lastScaleX = $!jf_scaleX;
        $!jf_lastScaleY = $!jf_scaleY;
    }
    method setMaxScale_2($maxScaleX is copy, $maxScaleY is copy) {
        $!jf_maxScaleX = $maxScaleX;
        $!jf_maxScaleY = $maxScaleY;
        $!jf_scaleProcessor.update_8($!jf_realOriginalImage, $!jf_originalImageArray, $!jf_twoImages, $!jf_bufferedImageIndex, $!jf_scaleX, $!jf_scaleY, $!jf_maxScaleX, $!jf_maxScaleY);
        self.updateImage_0();
    }
    method nextRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::nextRotation_0();
        self.updateImage_0();
    }
    method previousRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::previousRotation_0();
        self.updateImage_0();
    }
    method updateImage_0() {
        $!jf_imageRotationUtil.rotateImage_3($!jf_originalImageArray[0], $!jf_twoImages[$!jf_bufferedImageIndex], JR.i32(self.jf_angleInfo.getAngle_0() + 90));
        $!jf_alphaProcessor.updateAlpha_5($!jf_imageModifierUtil, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE, $!jf_twoImages[$!jf_bufferedImageIndex], 0, self.jf_alphaP);
        $!jf_setColorProcessor.updateColor_5($!jf_imageModifierUtil, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE, $!jf_twoImages[$!jf_bufferedImageIndex], 0, self.jf_basicColor);
        $!jf_changeColorProcessor.updateColor_5($!jf_imageModifierUtil, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE, $!jf_twoImages[$!jf_bufferedImageIndex], 0, self.jf_changeBasicColorP);
        self.swap_0();
    }
    method setFrame_1($index is copy) {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setFrame_1($index);
        self.updateImage_0();
    }
    method swap_0() {
        $!jf_imageToShow = $!jf_twoImages[$!jf_bufferedImageIndex];
        if (($!jf_bufferedImageIndex == 0)) {
            $!jf_bufferedImageIndex = 1;
        } else {
            $!jf_bufferedImageIndex = 0;
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $graphics.drawImage_4($!jf_imageToShow, $x, $y, self.jf_anchor);
    }
    method close_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::close_0();
        my $disposalUtil = JR.c('org::allbinary::DisposalUtil').getInstance_0();
        my $size2 = $!jf_twoImages.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_twoImages[$index]);
        }
        }
        my $size = $!jf_originalImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_originalImageArray[$index]);
        }
        }
        $disposalUtil.disposeImage_1($!jf_realOriginalImage);
        $disposalUtil.disposeImage_1($!jf_imageToShow);
    }
    method finalize_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::finalize_0();
        my $disposalUtil = JR.c('org::allbinary::DisposalUtil').getInstance_0();
        my $size2 = $!jf_twoImages.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_twoImages[$index]);
        }
        }
        my $size = $!jf_originalImageArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $disposalUtil.disposeImage_1($!jf_originalImageArray[$index]);
        }
        }
        $disposalUtil.disposeImage_1($!jf_realOriginalImage);
        $disposalUtil.disposeImage_1($!jf_imageToShow);
    }
}


JR.register('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation', org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation);

