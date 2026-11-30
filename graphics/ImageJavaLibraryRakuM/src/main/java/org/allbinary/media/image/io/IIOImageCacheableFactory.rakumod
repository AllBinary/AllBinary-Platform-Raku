# Generated Code Do Not Modify
# package org.allbinary.media.image.io
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_IIOImageCacheableFactory;

class org::allbinary::media::image::io::IIOImageCacheableFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_IIOImageCacheableFactory or org::allbinary::media::image::io::IIOImageCacheableFactory.jclinit; }

    method jclinit() {
        return if $jci_IIOImageCacheableFactory;
        $jci_IIOImageCacheableFactory = True;
    }

    method initFields_IIOImageCacheableFactory() {
        self;
    }
    method jinit_IIOImageCacheableFactory_0() {
        self.jinit_Object_0();
        self.initFields_IIOImageCacheableFactory();
        self;
    }
    method getInstance_1($key is copy) {
        return JR.c('org::allbinary::media::image::io::IIOImageCacheable').new.jinit_IIOImageCacheable_1($key);
    }
}


JR.register('org::allbinary::media::image::io::IIOImageCacheableFactory', org::allbinary::media::image::io::IIOImageCacheableFactory);

