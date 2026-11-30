# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageRotationUtil;
my $jsf_ImageRotationUtil__instance = Any;

class org::allbinary::media::image::ImageRotationUtil is java::lang::Object {
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageRotationUtil;
        $jci_ImageRotationUtil = True;
        $jsf_ImageRotationUtil__instance = JR.c('org::allbinary::media::image::ImageRotationUtil').new.jinit_ImageRotationUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageRotationUtil or org::allbinary::media::image::ImageRotationUtil.jclinit; $jsf_ImageRotationUtil__instance }

    method initFields_ImageRotationUtil() {
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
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
        return $originalImage;
    }
}


JR.register('org::allbinary::media::image::ImageRotationUtil', org::allbinary::media::image::ImageRotationUtil);

