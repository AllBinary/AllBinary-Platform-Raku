# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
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
    method createRotatedImage_2($originalImage is copy, $rotationInDegrees is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().getInstance_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
        if ($image.isMutable_0()) {
            my $originalPlayNImage = Any;
            if ($originalImage.isMutable_0()) {
                my $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage.getImage_0();
            } else {
                my $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage.getImage_0();
            }
            my $htmlImage = $image;
            my $canvasImage = $htmlImage.getImage_0();
            my $canvasSurface = $htmlImage.getCanvasSurface_1($canvasImage);
            $canvasSurface.translate_2(JR.div($originalPlayNImage.width_0(), 2), JR.div($originalPlayNImage.height_0(), 2));
            $canvasSurface.rotate_1(JR.f32(JR.c('java::lang::Math').toRadians_1($rotationInDegrees)));
            $canvasSurface.drawImage_3($originalPlayNImage, JR.div((-$originalPlayNImage.width_0()), 2), JR.div((-$originalPlayNImage.height_0()), 2));
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);

