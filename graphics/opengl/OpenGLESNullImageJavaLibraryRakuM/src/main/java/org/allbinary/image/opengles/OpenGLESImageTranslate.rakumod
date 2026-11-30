# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESImageTranslate;
my $jsf_OpenGLESImageTranslate__instance = Any;

class org::allbinary::image::opengles::OpenGLESImageTranslate is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESImageTranslate or org::allbinary::image::opengles::OpenGLESImageTranslate.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImageTranslate;
        $jci_OpenGLESImageTranslate = True;
        $jsf_OpenGLESImageTranslate__instance = JR.c('org::allbinary::image::opengles::OpenGLESImageTranslate').new.jinit_OpenGLESImageTranslate_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESImageTranslate or org::allbinary::image::opengles::OpenGLESImageTranslate.jclinit; $jsf_OpenGLESImageTranslate__instance }

    method initFields_OpenGLESImageTranslate() {
        self;
    }

    method jinit_OpenGLESImageTranslate_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESImageTranslate();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESImageTranslate or org::allbinary::image::opengles::OpenGLESImageTranslate.jclinit;
        return $jsf_OpenGLESImageTranslate__instance;
    }
    method translate_4($gl is copy, $openGLESImage is copy, $x is copy, $y is copy) {
        $openGLESImage.jf_imageProcessor.translate_3($gl, $x, $y);
    }
    method translate2_2($gl is copy, $openGLESImage is copy) {
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImageTranslate', org::allbinary::image::opengles::OpenGLESImageTranslate);

