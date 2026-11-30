# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLImageFactory;
my $jci_OpenGLESGL10ImageFactory;

class org::allbinary::image::opengles::OpenGLESGL10ImageFactory is org::allbinary::image::opengles::OpenGLImageFactory {

    submethod TWEAK() { $jci_OpenGLESGL10ImageFactory or org::allbinary::image::opengles::OpenGLESGL10ImageFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL10ImageFactory;
        $jci_OpenGLESGL10ImageFactory = True;
        org::allbinary::image::opengles::OpenGLImageFactory.jclinit;
    }

    method initFields_OpenGLESGL10ImageFactory() {
        self;
    }

    method jinit_OpenGLESGL10ImageFactory_0() {
        self.jinit_OpenGLImageFactory_0();
        self.initFields_OpenGLESGL10ImageFactory();
        self;
    }
    method getInstance_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        return JR.c('org::allbinary::image::opengles::OpenGLESGL10Image').new.jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL10ImageFactory', org::allbinary::image::opengles::OpenGLESGL10ImageFactory);

