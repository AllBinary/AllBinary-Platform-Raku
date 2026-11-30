# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_PreResourceImageUtil;
my $jsf_PreResourceImageUtil__instance = Any;

class org::allbinary::image::PreResourceImageUtil is java::lang::Object {

    submethod TWEAK() { $jci_PreResourceImageUtil or org::allbinary::image::PreResourceImageUtil.jclinit; }

    method jclinit() {
        return if $jci_PreResourceImageUtil;
        $jci_PreResourceImageUtil = True;
        $jsf_PreResourceImageUtil__instance = JR.c('org::allbinary::image::PreResourceImageUtil').new.jinit_PreResourceImageUtil_0();
    }
    method jsget_instance() is rw { $jci_PreResourceImageUtil or org::allbinary::image::PreResourceImageUtil.jclinit; $jsf_PreResourceImageUtil__instance }

    method initFields_PreResourceImageUtil() {
        self;
    }

    method jinit_PreResourceImageUtil_0() {
        self.jinit_Object_0();
        self.initFields_PreResourceImageUtil();
        self;
    }
    method getInstance_0() {
        $jci_PreResourceImageUtil or org::allbinary::image::PreResourceImageUtil.jclinit;
        return $jsf_PreResourceImageUtil__instance;
    }
    method encapsulate_1($image is copy) {
        return $image;
    }
    method updateGL_2($gl is copy, $image is copy) {
    }
    method update_2($graphics is copy, $image is copy) {
    }
}


JR.register('org::allbinary::image::PreResourceImageUtil', org::allbinary::image::PreResourceImageUtil);

