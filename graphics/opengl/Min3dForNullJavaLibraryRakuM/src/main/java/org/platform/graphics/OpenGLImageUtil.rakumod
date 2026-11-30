# Generated Code Do Not Modify
# package org.platform.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLImageUtilBase;
my $jci_OpenGLImageUtil;
my $jsf_OpenGLImageUtil__instance = Any;

class org::platform::graphics::OpenGLImageUtil is org::allbinary::image::opengles::OpenGLImageUtilBase {

    submethod TWEAK() { $jci_OpenGLImageUtil or org::platform::graphics::OpenGLImageUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageUtil;
        $jci_OpenGLImageUtil = True;
        org::allbinary::image::opengles::OpenGLImageUtilBase.jclinit;
        $jsf_OpenGLImageUtil__instance = JR.c('org::platform::graphics::OpenGLImageUtil').new.jinit_OpenGLImageUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLImageUtil or org::platform::graphics::OpenGLImageUtil.jclinit; $jsf_OpenGLImageUtil__instance }

    method initFields_OpenGLImageUtil() {
        self;
    }

    method jinit_OpenGLImageUtil_0() {
        self.jinit_OpenGLImageUtilBase_0();
        self.initFields_OpenGLImageUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLImageUtil or org::platform::graphics::OpenGLImageUtil.jclinit;
        return $jsf_OpenGLImageUtil__instance;
    }
}


JR.register('org::platform::graphics::OpenGLImageUtil', org::platform::graphics::OpenGLImageUtil);

