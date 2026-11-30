# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageScaleUtil;
my $jsf_ImageScaleUtil__instance = Any;

class org::allbinary::media::image::ImageScaleUtil is java::lang::Object {
    has $.jf_playnUtil is rw = Any;

    submethod TWEAK() { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageScaleUtil;
        $jci_ImageScaleUtil = True;
        $jsf_ImageScaleUtil__instance = JR.c('org::allbinary::media::image::ImageScaleUtil').new.jinit_ImageScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; $jsf_ImageScaleUtil__instance }

    method initFields_ImageScaleUtil() {
        $!jf_playnUtil = JR.c('playn::html::HTMLPlaynUtil').getInstance_0();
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
        my $scaleX = JR.f32(JR.ddiv($scaleNominatorX, $scaleDenominatorX));
        my $scaleY = JR.f32(JR.ddiv($scaleNominatorY, $scaleDenominatorY));
        return self.createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached);
    }
    method createImage_5($imageCache is copy, $originalImage is copy, $scaleX is copy, $scaleY is copy, $cached is copy) {
        return self.createImageInternal_3($originalImage, $scaleX, $scaleY);
    }
    method createImageInternal_3($originalImage is copy, $scaleX is copy, $scaleY is copy) {
        my $image = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0().createImageWH_2(JR.d2i((JR.f32(JR.f32($originalImage.getWidth_0()) * $scaleX))), JR.d2i((JR.f32(JR.f32($originalImage.getHeight_0()) * $scaleY))));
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
            my $canvas = $!jf_playnUtil.getCanvas_1($canvasImage);
            $canvas.drawScale_9($originalPlayNImage, 0, 0, $image.getWidth_0(), $image.getHeight_0(), 0, 0, $originalImage.getWidth_0(), $originalImage.getHeight_0());
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
}


JR.register('org::allbinary::media::image::ImageScaleUtil', org::allbinary::media::image::ImageScaleUtil);

