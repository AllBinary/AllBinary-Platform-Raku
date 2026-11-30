# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageScaleUtil;
my $jsf_ImageScaleUtil__instance = Any;

class org::allbinary::media::image::ImageScaleUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageCopyUtil is rw = Any;
    has $.jf_gameFeatureFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_NO_COPY is rw = Any;

    submethod TWEAK() { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageScaleUtil;
        $jci_ImageScaleUtil = True;
        $jsf_ImageScaleUtil__instance = JR.c('org::allbinary::media::image::ImageScaleUtil').new.jinit_ImageScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; $jsf_ImageScaleUtil__instance }

    method initFields_ImageScaleUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageCopyUtil = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0();
        $!jf_gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_NO_COPY = 'SWT should not copy images after initial loading as the alpha is not honored';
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
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.putF_3($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR);
            return $originalImage;
        }
        my $width = $originalImage.getWidth_0();
        my $height = $originalImage.getHeight_0();
        my $scaleX = JR.f32(JR.ddiv($scaleNominatorX, $scaleDenominatorX));
        my $scaleY = JR.f32(JR.ddiv($scaleNominatorY, $scaleDenominatorY));
        my $scaledImage = $!jf_imageCopyUtil.createImageWH_4($originalImage, JR.d2i((JR.f32($scaleX * JR.f32($width)))), JR.d2i((JR.f32($scaleY * JR.f32($height)))), $mutable);
        return $scaledImage;
    }
    method scale2_8($originalImage is copy, $originalImageArray is copy, $ximageToShowArray is copy, $unused is copy, $scaleX is copy, $scaleY is copy, $maxScaleX is copy, $maxScaleY is copy) {
        self.scale_9($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, True);
    }
    method scale_9($originalImage is copy, $originalImageArray is copy, $ximageToShowArray is copy, $unused is copy, $scaleX is copy, $scaleY is copy, $maxScaleX is copy, $maxScaleY is copy, $mutable is copy) {
        my $width = $originalImage.getWidth_0();
        my $height = $originalImage.getHeight_0();
        my $scaledImage = $!jf_imageCopyUtil.createImageWH_4($originalImage, JR.d2i((JR.f32($scaleX * JR.f32($width)))), JR.d2i((JR.f32($scaleY * JR.f32($height)))), $mutable);
        $originalImageArray[0] = $scaledImage;
    }
}


JR.register('org::allbinary::media::image::ImageScaleUtil', org::allbinary::media::image::ImageScaleUtil);

