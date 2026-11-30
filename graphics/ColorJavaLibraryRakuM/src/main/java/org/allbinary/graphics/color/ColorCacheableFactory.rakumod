# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_ColorCacheableFactory;

class org::allbinary::graphics::color::ColorCacheableFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_ColorCacheableFactory or org::allbinary::graphics::color::ColorCacheableFactory.jclinit; }

    method jclinit() {
        return if $jci_ColorCacheableFactory;
        $jci_ColorCacheableFactory = True;
    }

    method initFields_ColorCacheableFactory() {
        self;
    }
    method jinit_ColorCacheableFactory_0() {
        self.jinit_Object_0();
        self.initFields_ColorCacheableFactory();
        self;
    }
    method getInstance_1($key is copy) {
        return JR.c('org::allbinary::graphics::color::ColorCacheable').new.jinit_ColorCacheable_1($key);
    }
}


JR.register('org::allbinary::graphics::color::ColorCacheableFactory', org::allbinary::graphics::color::ColorCacheableFactory);

