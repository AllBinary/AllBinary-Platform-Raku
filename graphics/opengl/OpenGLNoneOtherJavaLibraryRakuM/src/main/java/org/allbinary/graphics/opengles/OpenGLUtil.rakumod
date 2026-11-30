# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLUtil;
my $jsf_OpenGLUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLUtil is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLUtil;
        $jci_OpenGLUtil = True;
        $jsf_OpenGLUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLUtil').new.jinit_OpenGLUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit; $jsf_OpenGLUtil__instance }

    method initFields_OpenGLUtil() {
        self;
    }

    method jinit_OpenGLUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLUtil or org::allbinary::graphics::opengles::OpenGLUtil.jclinit;
        return $jsf_OpenGLUtil__instance;
    }
    method addImage_1($image is copy) {
        return $image;
    }
    method clear_0() {
    }
    method addRunnable_1($runnable is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLUtil', org::allbinary::graphics::opengles::OpenGLUtil);

