# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESImageProcessor;
my $jsf_OpenGLESImageProcessor__instance = Any;

class org::allbinary::image::opengles::OpenGLESImageProcessor is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESImageProcessor or org::allbinary::image::opengles::OpenGLESImageProcessor.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImageProcessor;
        $jci_OpenGLESImageProcessor = True;
        $jsf_OpenGLESImageProcessor__instance = JR.c('org::allbinary::image::opengles::OpenGLESImageProcessor').new.jinit_OpenGLESImageProcessor_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESImageProcessor or org::allbinary::image::opengles::OpenGLESImageProcessor.jclinit; $jsf_OpenGLESImageProcessor__instance }

    method initFields_OpenGLESImageProcessor() {
        self;
    }

    method jinit_OpenGLESImageProcessor_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESImageProcessor();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESImageProcessor or org::allbinary::image::opengles::OpenGLESImageProcessor.jclinit;
        return $jsf_OpenGLESImageProcessor__instance;
    }
    method translate_3($gl is copy, $translateX is copy, $translateY is copy) {
        $gl.glTranslatef_3($translateX, $translateY, 0);
    }
    method rotate_2($gl is copy, $angle is copy) {
        $gl.glRotatef_4((-$angle), 0, 0, 1);
    }
    method scale_3($gl is copy, $scaleX is copy, $scaleY is copy) {
        $gl.glScalef_3($scaleX, $scaleY, 1);
    }
    method colorMask_5($gl is copy, $red is copy, $green is copy, $blue is copy, $alpha is copy) {
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImageProcessor', org::allbinary::image::opengles::OpenGLESImageProcessor);

