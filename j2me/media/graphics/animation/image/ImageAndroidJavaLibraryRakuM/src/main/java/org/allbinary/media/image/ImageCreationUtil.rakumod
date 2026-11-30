# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCreationUtil;
my $jsf_ImageCreationUtil__instance = Any;

class org::allbinary::media::image::ImageCreationUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageCreationUtil or org::allbinary::media::image::ImageCreationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCreationUtil;
        $jci_ImageCreationUtil = True;
        $jsf_ImageCreationUtil__instance = JR.c('org::allbinary::media::image::ImageCreationUtil').new.jinit_ImageCreationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCreationUtil or org::allbinary::media::image::ImageCreationUtil.jclinit; $jsf_ImageCreationUtil__instance }

    method initFields_ImageCreationUtil() {
        self;
    }
    method getInstance_0() {
        $jci_ImageCreationUtil or org::allbinary::media::image::ImageCreationUtil.jclinit;
        return $jsf_ImageCreationUtil__instance;
    }
    method jinit_ImageCreationUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageCreationUtil();
        self;
    }
    method createImageWH_2($width is copy, $height is copy) {
        my $image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().get_3(JR.getClass(self).getName_0(), $width, $height);
        return $image;
    }
    method createImage_4($width is copy, $height is copy, $maxScaleX is copy, $maxScaleY is copy) {
        my $image = JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0().get_3(JR.getClass(self).getName_0(), JR.i32(JR.d2i((JR.f32(JR.f32($width) * $maxScaleX))) + 1), JR.i32(JR.d2i((JR.f32(JR.f32($height) * $maxScaleY))) + 1));
        return $image;
    }
}


JR.register('org::allbinary::media::image::ImageCreationUtil', org::allbinary::media::image::ImageCreationUtil);

