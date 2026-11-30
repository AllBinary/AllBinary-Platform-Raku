# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLImageSpecificFactory;
my $jsf_OpenGLImageSpecificFactory__instance = Any;

class org::allbinary::image::opengles::OpenGLImageSpecificFactory is java::lang::Object {
    has $.jf_updating is rw = False;

    submethod TWEAK() { $jci_OpenGLImageSpecificFactory or org::allbinary::image::opengles::OpenGLImageSpecificFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageSpecificFactory;
        $jci_OpenGLImageSpecificFactory = True;
        $jsf_OpenGLImageSpecificFactory__instance = JR.c('org::allbinary::image::opengles::OpenGLImageSpecificFactory').new.jinit_OpenGLImageSpecificFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLImageSpecificFactory or org::allbinary::image::opengles::OpenGLImageSpecificFactory.jclinit; $jsf_OpenGLImageSpecificFactory__instance }

    method initFields_OpenGLImageSpecificFactory() {
        $!jf_updating = False;
        self;
    }

    method jinit_OpenGLImageSpecificFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLImageSpecificFactory();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLImageSpecificFactory or org::allbinary::image::opengles::OpenGLImageSpecificFactory.jclinit;
        return $jsf_OpenGLImageSpecificFactory__instance;
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageSpecificFactory', org::allbinary::image::opengles::OpenGLImageSpecificFactory);

