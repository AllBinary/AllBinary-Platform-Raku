# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLImageSpecificFactory;
my $jsf_OpenGLImageSpecificFactory__instance = Any;

class org::allbinary::image::opengles::OpenGLImageSpecificFactory is java::lang::Object {
    has $.jf_imageFactory is rw = Any;
    has $.jf_updating is rw = False;

    submethod TWEAK() { $jci_OpenGLImageSpecificFactory or org::allbinary::image::opengles::OpenGLImageSpecificFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageSpecificFactory;
        $jci_OpenGLImageSpecificFactory = True;
        $jsf_OpenGLImageSpecificFactory__instance = JR.c('org::allbinary::image::opengles::OpenGLImageSpecificFactory').new.jinit_OpenGLImageSpecificFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLImageSpecificFactory or org::allbinary::image::opengles::OpenGLImageSpecificFactory.jclinit; $jsf_OpenGLImageSpecificFactory__instance }

    method initFields_OpenGLImageSpecificFactory() {
        $!jf_imageFactory = JR.c('org::allbinary::image::opengles::OpenGLImageFactory').jsget_NULL_OPENGL_IMAGE_FACTORY;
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
    method setImageFactory_1($imageFactory is copy) {
        $!jf_imageFactory = $imageFactory;
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Selected Image Factory: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($!jf_imageFactory)).toString_0(), self, 'setImageFactory');
    }
    method getImageFactory_0() {
        return $!jf_imageFactory;
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageSpecificFactory', org::allbinary::image::opengles::OpenGLImageSpecificFactory);

