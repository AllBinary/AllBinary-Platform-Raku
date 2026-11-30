# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_BasicArrayListCacheableInterfaceFactory;

class org::allbinary::logic::util::cache::BasicArrayListCacheableInterfaceFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_BasicArrayListCacheableInterfaceFactory or org::allbinary::logic::util::cache::BasicArrayListCacheableInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListCacheableInterfaceFactory;
        $jci_BasicArrayListCacheableInterfaceFactory = True;
    }

    method initFields_BasicArrayListCacheableInterfaceFactory() {
        self;
    }

    method jinit_BasicArrayListCacheableInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicArrayListCacheableInterfaceFactory();
        self;
    }
    method getInstance_1($key is copy) {
        return JR.c('org::allbinary::logic::util::cache::BasicArrayListCacheable').new.jinit_BasicArrayListCacheable_0();
    }
}


JR.register('org::allbinary::logic::util::cache::BasicArrayListCacheableInterfaceFactory', org::allbinary::logic::util::cache::BasicArrayListCacheableInterfaceFactory);

