# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLImageFactory;
my $jci_OpenGLESGL11VBOImageFactory;

class org::allbinary::image::opengles::OpenGLESGL11VBOImageFactory is org::allbinary::image::opengles::OpenGLImageFactory {

    submethod TWEAK() { $jci_OpenGLESGL11VBOImageFactory or org::allbinary::image::opengles::OpenGLESGL11VBOImageFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL11VBOImageFactory;
        $jci_OpenGLESGL11VBOImageFactory = True;
        org::allbinary::image::opengles::OpenGLImageFactory.jclinit;
    }

    method initFields_OpenGLESGL11VBOImageFactory() {
        self;
    }

    method jinit_OpenGLESGL11VBOImageFactory_0() {
        self.jinit_OpenGLImageFactory_0();
        self.initFields_OpenGLESGL11VBOImageFactory();
        self;
    }
    method getInstance_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        return JR.c('org::allbinary::image::opengles::OpenGLESGL10Image').new.jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL11VBOImageFactory', org::allbinary::image::opengles::OpenGLESGL11VBOImageFactory);

