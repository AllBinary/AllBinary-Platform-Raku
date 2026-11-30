# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLVersionValidator;
my $jsf_OpenGLVersionValidator__instance = Any;

class org::allbinary::graphics::opengles::OpenGLVersionValidator is java::lang::Object {
    has $.jf_EGL_CONTEXT_CLIENT_VERSION_VALUE is rw = 0;

    submethod TWEAK() { $jci_OpenGLVersionValidator or org::allbinary::graphics::opengles::OpenGLVersionValidator.jclinit; }

    method jclinit() {
        return if $jci_OpenGLVersionValidator;
        $jci_OpenGLVersionValidator = True;
        $jsf_OpenGLVersionValidator__instance = JR.c('org::allbinary::graphics::opengles::OpenGLVersionValidator').new.jinit_OpenGLVersionValidator_0();
    }
    method jsget_instance() is rw { $jci_OpenGLVersionValidator or org::allbinary::graphics::opengles::OpenGLVersionValidator.jclinit; $jsf_OpenGLVersionValidator__instance }

    method initFields_OpenGLVersionValidator() {
        $!jf_EGL_CONTEXT_CLIENT_VERSION_VALUE = JR.i32(-1);
        self;
    }

    method jinit_OpenGLVersionValidator_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLVersionValidator();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLVersionValidator or org::allbinary::graphics::opengles::OpenGLVersionValidator.jclinit;
        return $jsf_OpenGLVersionValidator__instance;
    }
    method isGL31OrHigher_0() {
        return False;
    }
    method isAvailable_1($glVersionRequired is copy) {
        return False;
    }
    method setShaderComposite_2($shaderComposite is copy, $anyType is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLVersionValidator', org::allbinary::graphics::opengles::OpenGLVersionValidator);

