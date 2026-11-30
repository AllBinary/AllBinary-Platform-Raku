# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameFeatureImageCacheFactory;

class org::allbinary::image::GameFeatureImageCacheFactory is java::lang::Object {

    submethod TWEAK() { $jci_GameFeatureImageCacheFactory or org::allbinary::image::GameFeatureImageCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureImageCacheFactory;
        $jci_GameFeatureImageCacheFactory = True;
    }

    method initFields_GameFeatureImageCacheFactory() {
        self;
    }

    method jinit_GameFeatureImageCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameFeatureImageCacheFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameFeatureImageCacheFactory or org::allbinary::image::GameFeatureImageCacheFactory.jclinit;
        return JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0();
    }
    method init_0() {
        $jci_GameFeatureImageCacheFactory or org::allbinary::image::GameFeatureImageCacheFactory.jclinit;
        JR.c('org::allbinary::image::ImageCacheFactory').init_0();
    }
    method releaseAll_0() {
        $jci_GameFeatureImageCacheFactory or org::allbinary::image::GameFeatureImageCacheFactory.jclinit;
        JR.c('org::allbinary::image::ImageCacheFactory').getInstance_0().releaseAll_0();
    }
}


JR.register('org::allbinary::image::GameFeatureImageCacheFactory', org::allbinary::image::GameFeatureImageCacheFactory);

