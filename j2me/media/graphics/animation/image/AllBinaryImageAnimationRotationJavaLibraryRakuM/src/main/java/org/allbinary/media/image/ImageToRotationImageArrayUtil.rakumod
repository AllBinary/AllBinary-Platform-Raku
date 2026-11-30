# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageToRotationImageArrayUtil;
my $jsf_ImageToRotationImageArrayUtil__instance = Any;

class org::allbinary::media::image::ImageToRotationImageArrayUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageToRotationImageArrayUtil or org::allbinary::media::image::ImageToRotationImageArrayUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageToRotationImageArrayUtil;
        $jci_ImageToRotationImageArrayUtil = True;
        $jsf_ImageToRotationImageArrayUtil__instance = JR.c('org::allbinary::media::image::ImageToRotationImageArrayUtil').new.jinit_ImageToRotationImageArrayUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageToRotationImageArrayUtil or org::allbinary::media::image::ImageToRotationImageArrayUtil.jclinit; $jsf_ImageToRotationImageArrayUtil__instance }

    method initFields_ImageToRotationImageArrayUtil() {
        self;
    }
    method getInstance_0() {
        $jci_ImageToRotationImageArrayUtil or org::allbinary::media::image::ImageToRotationImageArrayUtil.jclinit;
        return $jsf_ImageToRotationImageArrayUtil__instance;
    }
    method jinit_ImageToRotationImageArrayUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageToRotationImageArrayUtil();
        self;
    }
    method generate_3($image is copy, $angleIncrement is copy, $totalAngle is copy) {
        my $imageRotationUtil = JR.c('org::allbinary::media::image::ImageRotationUtil').getInstance_0();
        my $totalFrames = JR.idiv($totalAngle, $angleIncrement);
        my $imageArray = JR.newArray($totalFrames, Any);
        $imageArray[0] = $image;
        {
            my $index = 1;
            loop (; ($index < $totalFrames); JR.inc('INT', $index, 1)) {
            $imageArray[$index] = $imageRotationUtil.createRotatedImage_2($image, JR.i32($index * $angleIncrement));
        }
        }
        return $imageArray;
    }
}


JR.register('org::allbinary::media::image::ImageToRotationImageArrayUtil', org::allbinary::media::image::ImageToRotationImageArrayUtil);

