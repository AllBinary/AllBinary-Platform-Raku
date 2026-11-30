# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLImageFactory;
my $jsf_OpenGLImageFactory__NULL_OPENGL_IMAGE_FACTORY = Any;

class org::allbinary::image::opengles::OpenGLImageFactory is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLImageFactory or org::allbinary::image::opengles::OpenGLImageFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageFactory;
        $jci_OpenGLImageFactory = True;
        $jsf_OpenGLImageFactory__NULL_OPENGL_IMAGE_FACTORY = JR.c('org::allbinary::image::opengles::OpenGLImageFactory').new.jinit_OpenGLImageFactory_0();
    }
    method jsget_NULL_OPENGL_IMAGE_FACTORY() is rw { $jci_OpenGLImageFactory or org::allbinary::image::opengles::OpenGLImageFactory.jclinit; $jsf_OpenGLImageFactory__NULL_OPENGL_IMAGE_FACTORY }

    method initFields_OpenGLImageFactory() {
        self;
    }

    method jinit_OpenGLImageFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLImageFactory();
        self;
    }
    method getInstance_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageFactory', org::allbinary::image::opengles::OpenGLImageFactory);

