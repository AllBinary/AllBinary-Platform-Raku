# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLESImageProcessor;
my $jci_ModifierOpenGLESImageProcessor;
my $jsf_ModifierOpenGLESImageProcessor__instanceC = Any;

class org::allbinary::image::opengles::ModifierOpenGLESImageProcessor is org::allbinary::image::opengles::OpenGLESImageProcessor {

    submethod TWEAK() { $jci_ModifierOpenGLESImageProcessor or org::allbinary::image::opengles::ModifierOpenGLESImageProcessor.jclinit; }

    method jclinit() {
        return if $jci_ModifierOpenGLESImageProcessor;
        $jci_ModifierOpenGLESImageProcessor = True;
        org::allbinary::image::opengles::OpenGLESImageProcessor.jclinit;
        $jsf_ModifierOpenGLESImageProcessor__instanceC = JR.c('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor').new.jinit_ModifierOpenGLESImageProcessor_0();
    }
    method jsget_instanceC() is rw { $jci_ModifierOpenGLESImageProcessor or org::allbinary::image::opengles::ModifierOpenGLESImageProcessor.jclinit; $jsf_ModifierOpenGLESImageProcessor__instanceC }

    method initFields_ModifierOpenGLESImageProcessor() {
        self;
    }

    method jinit_ModifierOpenGLESImageProcessor_0() {
        self.jinit_OpenGLESImageProcessor_0();
        self.initFields_ModifierOpenGLESImageProcessor();
        self;
    }
    method getInstance_0() {
        $jci_ModifierOpenGLESImageProcessor or org::allbinary::image::opengles::ModifierOpenGLESImageProcessor.jclinit;
        return $jsf_ModifierOpenGLESImageProcessor__instanceC;
    }
    method colorMask_5($gl is copy, $red is copy, $green is copy, $blue is copy, $alpha is copy) {
        $gl.glColor4f_4($red, $green, $blue, $alpha);
    }
}


JR.register('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor', org::allbinary::image::opengles::ModifierOpenGLESImageProcessor);

