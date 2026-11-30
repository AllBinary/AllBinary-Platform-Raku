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
    has $.jf_anchor is rw = 0;
    has $.jf_imageBasicArrayList is rw = Any;
    has $.jf_scaledImageBasicArrayList is rw = Any;
    has $.jf_scaleXBasicArrayList is rw = Any;
    has $.jf_scaleYBasicArrayList is rw = Any;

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
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_imageBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_scaledImageBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_scaleXBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_scaleYBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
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
        my $originalAndroidImage = $originalImage;
        my $originalBitmap = $originalAndroidImage.getBitmap_0();
        my $width = JR.d2i((JR.f32(JR.f32($originalBitmap.getWidth_0()) * $scaleX)));
        my $height = JR.d2i((JR.f32(JR.f32($originalBitmap.getHeight_0()) * $scaleY)));
        my $index = $!jf_imageBasicArrayList.indexOf_1($originalImage);
        my $alreadyAvailable = False;
        if (($index >= 0)) {
            my $scaleX2Float = $!jf_scaleXBasicArrayList.get_1($index);
            my $scaleX2 = $scaleX2Float.floatValue_0();
            my $scaleY2Float = $!jf_scaleYBasicArrayList.get_1($index);
            my $scaleY2 = $scaleY2Float.floatValue_0();
            if ((($scaleX2 == $scaleX) && ($scaleY2 == $scaleY))) {
                $alreadyAvailable = True;
            }
        }
        if ($alreadyAvailable) {
            return $!jf_scaledImageBasicArrayList.get_1($index);
        } else {
            my $scaledImage = self.getScaledImage_7($imageCache, $originalImage, $scaleX, $scaleY, $width, $height, $cached);
            $!jf_imageBasicArrayList.add_1($originalImage);
            $!jf_scaledImageBasicArrayList.add_1($scaledImage);
            $!jf_scaleXBasicArrayList.add_1($scaleX);
            $!jf_scaleYBasicArrayList.add_1($scaleY);
            return $scaledImage;
        }
    }
    method getScaledImage_7($imageCache is copy, $originalImage is copy, $scaleX is copy, $scaleY is copy, $width is copy, $height is copy, $cached is copy) {
        my $image = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        if ($cached) {
            $image = $imageCache.get_3(JR.getClass(self).getName_0(), $width, $height);
        } else {
            $image = $imageCache.get_3($!jf_commonStrings.jf_CREATE_IMAGE, $width, $height);
        }
        if ($image.isMutable_0()) {
            my $matrix = JR.c('android::graphics::Matrix').new.jinit_Matrix_0();
            self.scale_4($image, $matrix, $scaleX, $scaleY);
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $!jf_anchor);
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
    method scale_4($image is copy, $matrix is copy, $scaleX is copy, $scaleY is copy) {
        $matrix.setScale_2($scaleX, $scaleY);
        my $canvas = ($image).getCanvas_0();
        $canvas.concat_1($matrix);
    }
}


JR.register('org::allbinary::media::image::ImageScaleUtil', org::allbinary::media::image::ImageScaleUtil);

