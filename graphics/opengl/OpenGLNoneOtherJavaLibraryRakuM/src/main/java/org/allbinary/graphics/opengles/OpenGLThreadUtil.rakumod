# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLThreadUtil;
my $jsf_OpenGLThreadUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLThreadUtil is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLThreadUtil or org::allbinary::graphics::opengles::OpenGLThreadUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLThreadUtil;
        $jci_OpenGLThreadUtil = True;
        $jsf_OpenGLThreadUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLThreadUtil').new.jinit_OpenGLThreadUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLThreadUtil or org::allbinary::graphics::opengles::OpenGLThreadUtil.jclinit; $jsf_OpenGLThreadUtil__instance }

    method initFields_OpenGLThreadUtil() {
        self;
    }

    method jinit_OpenGLThreadUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLThreadUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLThreadUtil or org::allbinary::graphics::opengles::OpenGLThreadUtil.jclinit;
        return $jsf_OpenGLThreadUtil__instance;
    }
    method set_1($glSurfaceView is copy) {
    }
    method onPause_0() {
    }
    method onResume_0() {
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLThreadUtil', org::allbinary::graphics::opengles::OpenGLThreadUtil);

