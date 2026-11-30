# Generated Code Do Not Modify
# package org.platform.opengl
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLGLU;
my $jsf_OpenGLGLU__instance = Any;

class org::platform::opengl::OpenGLGLU is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLGLU or org::platform::opengl::OpenGLGLU.jclinit; }

    method jclinit() {
        return if $jci_OpenGLGLU;
        $jci_OpenGLGLU = True;
        $jsf_OpenGLGLU__instance = JR.c('org::platform::opengl::OpenGLGLU').new.jinit_OpenGLGLU_0();
    }
    method jsget_instance() is rw { $jci_OpenGLGLU or org::platform::opengl::OpenGLGLU.jclinit; $jsf_OpenGLGLU__instance }

    method initFields_OpenGLGLU() {
        self;
    }

    method jinit_OpenGLGLU_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLGLU();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLGLU or org::platform::opengl::OpenGLGLU.jclinit;
        return $jsf_OpenGLGLU__instance;
    }
    method gluLookAt_10($gl is copy, $eyeX is copy, $eyeY is copy, $eyeZ is copy, $centerX is copy, $centerY is copy, $centerZ is copy, $upX is copy, $upY is copy, $upZ is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method gluProject_12($gl is copy, $objX is copy, $objY is copy, $objZ is copy, $model is copy, $modelOffset is copy, $project is copy, $projectOffset is copy, $view is copy, $viewOffset is copy, $win is copy, $winOffset is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method gluUnProject_12($gl is copy, $winX is copy, $winY is copy, $winZ is copy, $model is copy, $modelOffset is copy, $project is copy, $projectOffset is copy, $view is copy, $viewOffset is copy, $obj is copy, $objOffset is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method glFrustumf_7($gl is copy, $lt is copy, $rt is copy, $btm is copy, $top is copy, $zNear is copy, $zFar is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::platform::opengl::OpenGLGLU', org::platform::opengl::OpenGLGLU);

