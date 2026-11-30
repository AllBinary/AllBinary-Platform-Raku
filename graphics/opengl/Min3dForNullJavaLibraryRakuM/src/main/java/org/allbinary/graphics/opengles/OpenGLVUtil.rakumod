# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::OpenGLVUtilBase;
my $jci_OpenGLVUtil;
my $jsf_OpenGLVUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLVUtil is org::allbinary::graphics::opengles::OpenGLVUtilBase {

    submethod TWEAK() { $jci_OpenGLVUtil or org::allbinary::graphics::opengles::OpenGLVUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLVUtil;
        $jci_OpenGLVUtil = True;
        org::allbinary::graphics::opengles::OpenGLVUtilBase.jclinit;
        $jsf_OpenGLVUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLVUtil').new.jinit_OpenGLVUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLVUtil or org::allbinary::graphics::opengles::OpenGLVUtil.jclinit; $jsf_OpenGLVUtil__instance }

    method initFields_OpenGLVUtil() {
        self;
    }

    method jinit_OpenGLVUtil_0() {
        self.jinit_OpenGLVUtilBase_0();
        self.initFields_OpenGLVUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLVUtil or org::allbinary::graphics::opengles::OpenGLVUtil.jclinit;
        return $jsf_OpenGLVUtil__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLVUtil', org::allbinary::graphics::opengles::OpenGLVUtil);

