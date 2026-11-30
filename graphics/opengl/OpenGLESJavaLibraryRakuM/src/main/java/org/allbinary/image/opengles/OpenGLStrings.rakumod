# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLStrings;
my $jsf_OpenGLStrings__instance = Any;

class org::allbinary::image::opengles::OpenGLStrings is java::lang::Object {
    has $.jf_GL_ERROR_LABEL is rw = Any;
    has $.jf_SET is rw = Any;

    submethod TWEAK() { $jci_OpenGLStrings or org::allbinary::image::opengles::OpenGLStrings.jclinit; }

    method jclinit() {
        return if $jci_OpenGLStrings;
        $jci_OpenGLStrings = True;
        $jsf_OpenGLStrings__instance = JR.c('org::allbinary::image::opengles::OpenGLStrings').new.jinit_OpenGLStrings_0();
    }
    method jsget_instance() is rw { $jci_OpenGLStrings or org::allbinary::image::opengles::OpenGLStrings.jclinit; $jsf_OpenGLStrings__instance }

    method initFields_OpenGLStrings() {
        $!jf_GL_ERROR_LABEL = 'GLError: ';
        $!jf_SET = 'set(GL10)';
        self;
    }

    method jinit_OpenGLStrings_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLStrings();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLStrings or org::allbinary::image::opengles::OpenGLStrings.jclinit;
        return $jsf_OpenGLStrings__instance;
    }
}


JR.register('org::allbinary::image::opengles::OpenGLStrings', org::allbinary::image::opengles::OpenGLStrings);

