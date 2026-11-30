# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCopyUtil;
my $jsf_ImageCopyUtil__instance = Any;

class org::allbinary::media::image::ImageCopyUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_imageCreationUtil is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_gameFeatureFactory is rw = Any;
    has $.jf_features is rw = Any;
    has $.jf_NO_COPY is rw = Any;

    submethod TWEAK() { $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCopyUtil;
        $jci_ImageCopyUtil = True;
        $jsf_ImageCopyUtil__instance = JR.c('org::allbinary::media::image::ImageCopyUtil').new.jinit_ImageCopyUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit; $jsf_ImageCopyUtil__instance }

    method initFields_ImageCopyUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageCreationUtil = JR.c('org::allbinary::media::image::ImageCreationUtil').getInstance_0();
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
        $!jf_features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        $!jf_NO_COPY = 'J2ME does not need to copy images after initial loading';
        self;
    }
    method getInstance_0() {
        $jci_ImageCopyUtil or org::allbinary::media::image::ImageCopyUtil.jclinit;
        return $jsf_ImageCopyUtil__instance;
    }
    method jinit_ImageCopyUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageCopyUtil();
        self;
    }
    method createImageForRotation_1($originalImage is copy) {
        return self.createImage_1($originalImage);
    }
    method createImage_1($originalImage is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.put_4($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR, JR.c('java::lang::Exception').new.jinit_Exception_0());
            return $originalImage;
        }
        my $image = $!jf_imageCreationUtil.createImageWH_2($originalImage.getWidth_0(), $originalImage.getHeight_0());
        if ($image.isMutable_0()) {
            $image.getGraphics_0().drawImage_4($originalImage, 0, 0, $!jf_anchor);
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
    method createImageScale_3($originalImage is copy, $canvasScale is copy, $resize is copy) {
        if ((!$!jf_features.isFeature_1($!jf_gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION))) {
            $!jf_logUtil.put_4($!jf_NO_COPY, self, $!jf_commonStrings.jf_CONSTRUCTOR, JR.c('java::lang::Exception').new.jinit_Exception_0());
            return $originalImage;
        }
        my $newWidth = JR.d2i((JR.f32(JR.f32($originalImage.getWidth_0()) * $canvasScale)));
        my $newHeight = JR.d2i((JR.f32(JR.f32($originalImage.getHeight_0()) * $canvasScale)));
        if ($resize) {
            if (($newWidth < $newHeight)) {
                $newWidth = $newHeight;
            }
            if (($newHeight < $newWidth)) {
                $newHeight = $newWidth;
            }
        }
        my $image = $!jf_imageCreationUtil.createImageWH_2($newWidth, $newHeight);
        if ($image.isMutable_0()) {
            my $halfWidthDelta = JR.idiv((JR.i32($newWidth - $originalImage.getWidth_0())), 2);
            my $halfHeightDelta = JR.idiv((JR.i32($newHeight - $originalImage.getHeight_0())), 2);
            my $graphics = $image.getGraphics_0();
            $graphics.drawImage_4($originalImage, $halfWidthDelta, $halfHeightDelta, $!jf_anchor);
            return $image;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Mutable'));
        }
    }
}


JR.register('org::allbinary::media::image::ImageCopyUtil', org::allbinary::media::image::ImageCopyUtil);

