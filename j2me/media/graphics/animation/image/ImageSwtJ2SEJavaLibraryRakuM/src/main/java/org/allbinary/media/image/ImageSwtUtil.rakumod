# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageSwtUtil;
my $jsf_ImageSwtUtil__instance = Any;

class org::allbinary::media::image::ImageSwtUtil is java::lang::Object {

    submethod TWEAK() { $jci_ImageSwtUtil or org::allbinary::media::image::ImageSwtUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageSwtUtil;
        $jci_ImageSwtUtil = True;
        $jsf_ImageSwtUtil__instance = JR.c('org::allbinary::media::image::ImageSwtUtil').new.jinit_ImageSwtUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageSwtUtil or org::allbinary::media::image::ImageSwtUtil.jclinit; $jsf_ImageSwtUtil__instance }

    method initFields_ImageSwtUtil() {
        self;
    }

    method jinit_ImageSwtUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageSwtUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImageSwtUtil or org::allbinary::media::image::ImageSwtUtil.jclinit;
        return $jsf_ImageSwtUtil__instance;
    }
}


JR.register('org::allbinary::media::image::ImageSwtUtil', org::allbinary::media::image::ImageSwtUtil);

