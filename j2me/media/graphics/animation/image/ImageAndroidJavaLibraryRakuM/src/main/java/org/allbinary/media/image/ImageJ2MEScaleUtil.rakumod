# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageJ2MEScaleUtil;
my $jsf_ImageJ2MEScaleUtil__instance = Any;

class org::allbinary::media::image::ImageJ2MEScaleUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageJ2MEScaleUtil;
        $jci_ImageJ2MEScaleUtil = True;
        $jsf_ImageJ2MEScaleUtil__instance = JR.c('org::allbinary::media::image::ImageJ2MEScaleUtil').new.jinit_ImageJ2MEScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit; $jsf_ImageJ2MEScaleUtil__instance }

    method initFields_ImageJ2MEScaleUtil() {
        self;
    }
    method getInstance_0() {
        $jci_ImageJ2MEScaleUtil or org::allbinary::media::image::ImageJ2MEScaleUtil.jclinit;
        return $jsf_ImageJ2MEScaleUtil__instance;
    }
    method jinit_ImageJ2MEScaleUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageJ2MEScaleUtil();
        self;
    }
    method scaleArray_3($images is copy, $width is copy, $height is copy) {
        {
            my $index = 0;
            loop (; ($index < $images.elems); JR.inc('INT', $index, 1)) {
            my $image = $images[$index];
            $images[$index] = JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0().createImage2_7(JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0(), $image, JR.f32(JR.ddiv(JR.f32($width), 2.0e0)), JR.f32($image.getWidth_0()), JR.f32($height), JR.f32($image.getHeight_0()), False);
        }
        }
        return $images;
    }
    method scale_3($image is copy, $width is copy, $height is copy) {
        return JR.c('org::allbinary::media::image::ImageScaleUtil').getInstance_0().createImage2_7(JR.c('org::allbinary::image::GameFeatureImageCacheFactory').getInstance_0(), $image, JR.f32($width), JR.f32($image.getWidth_0()), JR.f32($height), JR.f32($image.getHeight_0()), False);
    }
}


JR.register('org::allbinary::media::image::ImageJ2MEScaleUtil', org::allbinary::media::image::ImageJ2MEScaleUtil);

