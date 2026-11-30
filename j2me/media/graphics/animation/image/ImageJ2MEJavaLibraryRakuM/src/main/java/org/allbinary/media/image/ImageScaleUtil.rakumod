# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageScaleUtil;
my $jsf_ImageScaleUtil__instance = Any;

class org::allbinary::media::image::ImageScaleUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageScaleUtil;
        $jci_ImageScaleUtil = True;
        $jsf_ImageScaleUtil__instance = JR.c('org::allbinary::media::image::ImageScaleUtil').new.jinit_ImageScaleUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageScaleUtil or org::allbinary::media::image::ImageScaleUtil.jclinit; $jsf_ImageScaleUtil__instance }

    method initFields_ImageScaleUtil() {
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
        return $originalImage;
    }
}


JR.register('org::allbinary::media::image::ImageScaleUtil', org::allbinary::media::image::ImageScaleUtil);

