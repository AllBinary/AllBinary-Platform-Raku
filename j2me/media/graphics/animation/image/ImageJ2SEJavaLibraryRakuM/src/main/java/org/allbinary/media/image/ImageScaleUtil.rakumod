# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageScaleUtil;
my $jsf_ImageScaleUtil__instance = Any;

class org::allbinary::media::image::ImageScaleUtil is java::lang::Object {
    has $.jf_imageUtil is rw = Any;
    has $.jf_imageJ2SEUtil is rw = Any;
    has $.jf_imageCreationUtil is rw = Any;

    submethod TWEAK() { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageScaleUtil;
        $jci_ImageScaleUtil = True;
        $jsf_ImageScaleUtil__instance = JR.c('org::allbinary::media::image::ImageScaleUtil').new.jinit_ImageScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; $jsf_ImageScaleUtil__instance }

    method initFields_ImageScaleUtil() {
        $!jf_imageUtil = JR.c('org::allbinary::media::image::ImageUtil').getInstance_0();
        $!jf_imageJ2SEUtil = JR.c('org::allbinary::media::image::ImageJ2SEUtil').getInstance_0();
        $!jf_imageCreationUtil = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit;
        return $jsf_ImageScaleUtil__instance;
    }
    method jinit_ImageScaleUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageScaleUtil();
        self;
    }
    method createImage2_7($imageCache is copy, $originalImage is copy, $scaleNominatorX is copy, $scaleDenominatorX is copy, $scaleNominatorY is copy, $scaleDenominatorY is copy, $cached is copy) {
        return self.createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, True);
    }
    method createImage3_8($imageCache is copy, $originalImage is copy, $scaleNominatorX is copy, $scaleDenominatorX is copy, $scaleNominatorY is copy, $scaleDenominatorY is copy, $cached is copy, $mutable is copy) {
        my $width = $originalImage.getWidth_0();
        my $height = $originalImage.getHeight_0();
        my $scaleX = JR.f32(JR.ddiv($scaleNominatorX, $scaleDenominatorX));
        my $scaleY = JR.f32(JR.ddiv($scaleNominatorY, $scaleDenominatorY));
        my $image = Any;
        if ($cached) {
            $image = $imageCache.get_3(JR.getClass(self).getName_0(), JR.d2i((JR.f32(JR.f32($width) * $scaleX))), JR.d2i((JR.f32(JR.f32($height) * $scaleY))));
        } else {
            $image = $imageCache.get_3('createImage', JR.d2i((JR.f32(JR.f32($width) * $scaleX))), JR.d2i((JR.f32(JR.f32($height) * $scaleY))));
        }
        self.scale_5($originalImage, $image, $scaleX, $scaleY, True);
        return $image;
    }
    method scale2_8($originalImage is copy, $originalImageArray is copy, $ximageToShowArray is copy, $unused is copy, $scaleX is copy, $scaleY is copy, $maxScaleX is copy, $maxScaleY is copy) {
        if (((JR.f32($maxScaleX * JR.f32($originalImage.getWidth_0())) > JR.f32($originalImageArray[0].getWidth_0())) || (JR.f32($maxScaleY * JR.f32($originalImage.getHeight_0())) > JR.f32($originalImageArray[0].getHeight_0())))) {
            $originalImageArray[0] = $!jf_imageCreationUtil.createImage_4($originalImage.getWidth_0(), $originalImage.getHeight_0(), $maxScaleX, $maxScaleY);
        }
        self.scale_5($originalImage, $originalImageArray[0], $scaleX, $scaleY, False);
    }
    method scale_5($originalImage is copy, $newMaxSizeImage is copy, $scaleX is copy, $scaleY is copy, $clear is copy) {
        my $bufferedImage = $!jf_imageUtil.getBufferedImage_1($originalImage);
        my $newBufferedImage = $!jf_imageUtil.getBufferedImage_1($newMaxSizeImage);
        my $at = JR.c('java::awt::geom::AffineTransform').getScaleInstance_2($scaleX, $scaleY);
        my $g = $newBufferedImage.createGraphics_0();
        if ($clear) {
            $g.setBackground_1($!jf_imageJ2SEUtil.jf_TRANSPARENT_COLOR);
            $g.clearRect_4(0, 0, $newBufferedImage.getWidth_0(), $newBufferedImage.getHeight_0());
        }
        $g.drawRenderedImage_2($bufferedImage, $at);
        $g.dispose_0();
    }
}


JR.register('org::allbinary::media::image::ImageScaleUtil', org::allbinary::media::image::ImageScaleUtil);

