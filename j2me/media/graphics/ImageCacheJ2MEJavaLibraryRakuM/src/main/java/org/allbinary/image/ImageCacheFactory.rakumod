# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageCacheFactory;
my $jsf_ImageCacheFactory__IMAGE_CACHE = Any;

class org::allbinary::image::ImageCacheFactory is java::lang::Object {

    submethod TWEAK() { $jci_ImageCacheFactory or org::allbinary::image::ImageCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_ImageCacheFactory;
        $jci_ImageCacheFactory = True;
        $jsf_ImageCacheFactory__IMAGE_CACHE = JR.c('org::allbinary::image::ImageCache').new.jinit_ImageCache_0();
    }
    method jsget_IMAGE_CACHE() is rw { $jci_ImageCacheFactory or org::allbinary::image::ImageCacheFactory.jclinit; $jsf_ImageCacheFactory__IMAGE_CACHE }

    method initFields_ImageCacheFactory() {
        self;
    }

    method jinit_ImageCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_ImageCacheFactory();
        self;
    }
    method getInstance_0() {
        $jci_ImageCacheFactory or org::allbinary::image::ImageCacheFactory.jclinit;
        return $jsf_ImageCacheFactory__IMAGE_CACHE;
    }
    method init_0() {
        $jci_ImageCacheFactory or org::allbinary::image::ImageCacheFactory.jclinit;
    }
}


JR.register('org::allbinary::image::ImageCacheFactory', org::allbinary::image::ImageCacheFactory);

