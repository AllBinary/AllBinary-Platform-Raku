# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {
    has $.jf_playnUtil is rw = Any;

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
        $!jf_playnUtil = JR.c('playn::html::HTMLPlaynUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit;
        return $jsf_ImageRotationUtil__instance;
    }
    method jinit_ImageRotationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageRotationUtil();
        self;
    }
    method rotateImage_3($originalImage is copy, $image is copy, $totalAngle is copy) {
        if ($image.isMutable_0()) {
            my $htmlImage = $image;
            my $canvasImage = $htmlImage.getImage_0();
            my $canvas = $!jf_playnUtil.getCanvas_1($canvasImage);
            $canvas.save_0();
            $canvas.clear_0();
            $canvas.translate_2(JR.idiv($originalImage.getWidth_0(), 2), JR.idiv($originalImage.getHeight_0(), 2));
            my $image2 = self.rotateImageCanvasSurface_4($originalImage, $image, $canvas, $totalAngle);
            self.drawImage_3($originalImage, $image, $canvas);
            $canvas.restore_0();
            return $image2;
        } else {
            return Any;
        }
    }
    method rotateImageCanvasSurfaceClear_4($originalImage is copy, $image is copy, $canvasSurface is copy, $totalAngle is copy) {
        if ($image.isMutable_0()) {
            $canvasSurface.translate_2(JR.idiv(JR.i32(-$originalImage.getWidth_0()), 2), JR.idiv(JR.i32(-$originalImage.getHeight_0()), 2));
            $canvasSurface.clear_0();
            $canvasSurface.translate_2(JR.idiv($originalImage.getWidth_0(), 2), JR.idiv($originalImage.getHeight_0(), 2));
            return self.rotateImageCanvasSurface_4($originalImage, $image, $canvasSurface, $totalAngle);
        } else {
            return Any;
        }
    }
    method rotateImageCanvasSurface_4($originalImage is copy, $image is copy, $canvasSurface is copy, $totalAngle is copy) {
        if ($image.isMutable_0()) {
            $canvasSurface.rotate_1(JR.f32(JR.c('java::lang::Math').toRadians_1($totalAngle)));
            return $image;
        } else {
            return Any;
        }
    }
    method drawImage_3($originalImage is copy, $image is copy, $canvasSurface is copy) {
        my $originalPlayNImage = Any;
        if ($originalImage.isMutable_0()) {
            my $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage.getImage_0();
        } else {
            my $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage.getImage_0();
        }
        $canvasSurface.draw_3($originalPlayNImage, JR.idiv(JR.i32(-$originalImage.getWidth_0()), 2), JR.idiv(JR.i32(-$originalImage.getHeight_0()), 2));
    }
    method createRotatedImage_2($originalImage is copy, $rotationInDegrees is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
        my $rotatedImage = self.rotateImage_3($originalImage, $image, $rotationInDegrees);
        if ((!($rotatedImage).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
        return $rotatedImage;
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);

