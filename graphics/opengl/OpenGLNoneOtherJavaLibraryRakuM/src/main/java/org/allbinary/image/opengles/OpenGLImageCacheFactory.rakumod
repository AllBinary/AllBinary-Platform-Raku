# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLImageCacheFactory;
my $jsf_OpenGLImageCacheFactory__IMAGE_CACHE = Any;

class org::allbinary::image::opengles::OpenGLImageCacheFactory is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLImageCacheFactory or org::allbinary::image::opengles::OpenGLImageCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLImageCacheFactory;
        $jci_OpenGLImageCacheFactory = True;
        $jsf_OpenGLImageCacheFactory__IMAGE_CACHE = JR.c('org::allbinary::image::ImageCache').jsget_NULL_IMAGE_CACHE;
    }
    method jsget_IMAGE_CACHE() is rw { $jci_OpenGLImageCacheFactory or org::allbinary::image::opengles::OpenGLImageCacheFactory.jclinit; $jsf_OpenGLImageCacheFactory__IMAGE_CACHE }

    method initFields_OpenGLImageCacheFactory() {
        self;
    }

    method jinit_OpenGLImageCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLImageCacheFactory();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLImageCacheFactory or org::allbinary::image::opengles::OpenGLImageCacheFactory.jclinit;
        return $jsf_OpenGLImageCacheFactory__IMAGE_CACHE;
    }
    method init_0() {
        $jci_OpenGLImageCacheFactory or org::allbinary::image::opengles::OpenGLImageCacheFactory.jclinit;
        if ((!($jsf_OpenGLImageCacheFactory__IMAGE_CACHE).defined)) {
        }
    }
}


JR.register('org::allbinary::image::opengles::OpenGLImageCacheFactory', org::allbinary::image::opengles::OpenGLImageCacheFactory);

