# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageBaseRotationAnimation;
my $jci_AllBinaryHTMLImageRotationAnimation;

class org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation is org::allbinary::animation::image::ImageBaseRotationAnimation {
    has $.jf_imageRotationUtil is rw = Any;
    has $.jf_imageModifierUtil is rw = Any;
    has $.jf_originalImage is rw = Any;
    has $.jf_twoImages is rw = Any;
    has $.jf_canvasSurfaceArray is rw = Any;
    has $.jf_imageToShow is rw = Any;
    has $.jf_bufferedImageIndex is rw = 0;
    has $.jf_alphaProcessor is rw = Any;

    submethod TWEAK() { $jci_AllBinaryHTMLImageRotationAnimation or org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryHTMLImageRotationAnimation;
        $jci_AllBinaryHTMLImageRotationAnimation = True;
        org::allbinary::animation::image::ImageBaseRotationAnimation.jclinit;
    }

    method initFields_AllBinaryHTMLImageRotationAnimation() {
        $!jf_imageRotationUtil = JR.c('org::allbinary::media::image::ImageRotationUtil').getInstance_0();
        $!jf_imageModifierUtil = JR.c('org::allbinary::media::image::ImageModifierUtil').getInstanceOrCreate_0();
        $!jf_twoImages = JR.newArray(2, Any);
        $!jf_canvasSurfaceArray = JR.newArray(2, Any);
        $!jf_alphaProcessor = JR.c('org::allbinary::animation::image::AlphaBaseProcessor').getInstance_0();
        self;
    }
    method jinit_AllBinaryHTMLImageRotationAnimation_5($originalImage is copy, $image is copy, $angleInfo is copy, $totalAngle is copy, $animationBehavior is copy) {
        self.jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        self.initFields_AllBinaryHTMLImageRotationAnimation();
        $!jf_originalImage = $originalImage;
        $!jf_imageToShow = $image;
        $!jf_twoImages[0] = $image;
        $!jf_twoImages[1] = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImage_1($image);
        $!jf_canvasSurfaceArray[0] = self.getCanvasSurface_1($!jf_twoImages[0]);
        $!jf_canvasSurfaceArray[1] = self.getCanvasSurface_1($!jf_twoImages[1]);
        self;
    }
    method getCanvasSurface_1($image is copy) {
        my $htmlImage = $image;
        my $canvasImage = $htmlImage.getImage_0();
        my $playN = JR.c('playn::core::PlayN').getInstance_0();
        my $htmlGraphics = $playN.graphics_0();
        my $canvas = $htmlGraphics.get_1($canvasImage);
        $canvas.translate_2(JR.idiv($!jf_originalImage.getWidth_0(), 2), JR.idiv($!jf_originalImage.getHeight_0(), 2));
        return $canvas;
    }
    method setBasicColorP_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getBasicColorP_0()).defined) || (self.getBasicColorP_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::setBasicColorP_1($basicColor);
        if ($changed) {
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
    method nextRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::nextRotation_0();
        self.updateImage_0();
    }
    method previousRotation_0() {
        self.org::allbinary::animation::image::ImageBaseRotationAnimation::previousRotation_0();
        self.updateImage_0();
    }
    method updateImage_0() {
        my $canvasSurface = $!jf_canvasSurfaceArray[$!jf_bufferedImageIndex];
        $canvasSurface.save_0();
        $!jf_imageRotationUtil.rotateImageCanvasSurfaceClear_4($!jf_originalImage, $!jf_twoImages[$!jf_bufferedImageIndex], $canvasSurface, JR.i32(self.jf_angleInfo.getAngle_0() + 90));
        $!jf_alphaProcessor.setAlpha_4($!jf_imageModifierUtil, $!jf_originalImage, $!jf_twoImages[$!jf_bufferedImageIndex], self.jf_alphaP);
        $!jf_imageRotationUtil.drawImage_3($!jf_originalImage, $!jf_imageToShow, $canvasSurface);
        $canvasSurface.restore_0();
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
}


JR.register('org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation', org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation);

