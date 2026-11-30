# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageJ2SEUtil;
my $jsf_ImageJ2SEUtil__instance = Any;

class org::allbinary::media::image::ImageJ2SEUtil is java::lang::Object {
    has $.jf_TRANSPARENT_COLOR is rw = Any;

    submethod TWEAK() { $jci_ImageJ2SEUtil or org::allbinary::media::image::ImageJ2SEUtil.jclinit; }

    method jclinit() {
        return if $jci_ImageJ2SEUtil;
        $jci_ImageJ2SEUtil = True;
        $jsf_ImageJ2SEUtil__instance = JR.c('org::allbinary::media::image::ImageJ2SEUtil').new.jinit_ImageJ2SEUtil_0();
    }
    method jsget_instance() is rw { $jci_ImageJ2SEUtil or org::allbinary::media::image::ImageJ2SEUtil.jclinit; $jsf_ImageJ2SEUtil__instance }

    method initFields_ImageJ2SEUtil() {
        $!jf_TRANSPARENT_COLOR = JR.c('java::awt::Color').new.jinit_Color_4(0, 0, 0, 0);
        self;
    }

    method jinit_ImageJ2SEUtil_0() {
        self.jinit_Object_0();
        self.initFields_ImageJ2SEUtil();
        self;
    }
    method getInstance_0() {
        $jci_ImageJ2SEUtil or org::allbinary::media::image::ImageJ2SEUtil.jclinit;
        return $jsf_ImageJ2SEUtil__instance;
    }
}


JR.register('org::allbinary::media::image::ImageJ2SEUtil', org::allbinary::media::image::ImageJ2SEUtil);

