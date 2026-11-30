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
        my $scaledImages = JR.newArray($images.elems, Any);
        {
            my $index = $images.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $scaledImages[$index] = self.scale_3($images[$index], $width, $height);
        }
        }
        return $scaledImages;
    }
    method scale_3($image is copy, $width is copy, $height is copy) {
        my $scaledImage = JR.c('org::allbinary::media::image::ImageCopyUtil').getInstance_0().createImageWH_4($image, $width, $height, True);
        return $scaledImage;
    }
}


JR.register('org::allbinary::media::image::ImageJ2MEScaleUtil', org::allbinary::media::image::ImageJ2MEScaleUtil);

