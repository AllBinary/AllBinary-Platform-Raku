# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLImageFactory;
my $jci_OpenGLESGL11ExtImageFactory;

class org::allbinary::image::opengles::OpenGLESGL11ExtImageFactory is org::allbinary::image::opengles::OpenGLImageFactory {

    submethod TWEAK() { $jci_OpenGLESGL11ExtImageFactory or org::allbinary::image::opengles::OpenGLESGL11ExtImageFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL11ExtImageFactory;
        $jci_OpenGLESGL11ExtImageFactory = True;
        org::allbinary::image::opengles::OpenGLImageFactory.jclinit;
    }

    method initFields_OpenGLESGL11ExtImageFactory() {
        self;
    }

    method jinit_OpenGLESGL11ExtImageFactory_0() {
        self.jinit_OpenGLImageFactory_0();
        self.initFields_OpenGLESGL11ExtImageFactory();
        self;
    }
    method getInstance_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        return JR.c('org::allbinary::image::opengles::OpenGLESGL11ExtImage').new.jinit_OpenGLESGL11ExtImage_3($image, $bitmapFactory, $textureFactory);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL11ExtImageFactory', org::allbinary::image::opengles::OpenGLESGL11ExtImageFactory);

