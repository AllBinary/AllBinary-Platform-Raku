# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCompleteUtil;
my $jsf_ImageCompleteUtil__instance = Any;

class org::allbinary::media::image::ImageCompleteUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageCompleteUtil;
        $jci_ImageCompleteUtil = True;
        $jsf_ImageCompleteUtil__instance = JR.c('org::allbinary::media::image::ImageCompleteUtil').new.jinit_ImageCompleteUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit; $jsf_ImageCompleteUtil__instance }

    method initFields_ImageCompleteUtil() {
        self;
    }

    method jinit_ImageCompleteUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageCompleteUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImageCompleteUtil or org::allbinary::media::image::ImageCompleteUtil.jclinit;
        return $jsf_ImageCompleteUtil__instance;
    }
    method waitForImage_2($image is copy, $name is copy) {
    }
}


JR.register('org::allbinary::media::image::ImageCompleteUtil', org::allbinary::media::image::ImageCompleteUtil);

