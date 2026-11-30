# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_BufferedImageCacheableFactory;

class org::allbinary::media::image::cache::BufferedImageCacheableFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_BufferedImageCacheableFactory or org::allbinary::media::image::cache::BufferedImageCacheableFactory.jclinit; }

    method jclinit() {
        return if $jci_BufferedImageCacheableFactory;
        $jci_BufferedImageCacheableFactory = True;
    }

    method initFields_BufferedImageCacheableFactory() {
        self;
    }
    method jinit_BufferedImageCacheableFactory_0() {
        self.jinit_Object_0();
        self.initFields_BufferedImageCacheableFactory();
        self;
    }
    method getInstance_1($key is copy) {
        return JR.c('org::allbinary::media::image::cache::BufferedImageCacheable').new.jinit_BufferedImageCacheable_1($key);
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImageCacheableFactory', org::allbinary::media::image::cache::BufferedImageCacheableFactory);

