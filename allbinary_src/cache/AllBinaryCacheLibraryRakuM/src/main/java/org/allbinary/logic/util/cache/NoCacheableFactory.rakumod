# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface;
my $jci_NoCacheableFactory;

class org::allbinary::logic::util::cache::NoCacheableFactory is java::lang::Object does org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {

    submethod TWEAK() { $jci_NoCacheableFactory or org::allbinary::logic::util::cache::NoCacheableFactory.jclinit; }

    method jclinit() {
        return if $jci_NoCacheableFactory;
        $jci_NoCacheableFactory = True;
    }

    method initFields_NoCacheableFactory() {
        self;
    }
    method jinit_NoCacheableFactory_0() {
        self.jinit_Object_0();
        self.initFields_NoCacheableFactory();
        self;
    }
    method getInstance_1($key is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('This Factory Does Not'));
    }
}


JR.register('org::allbinary::logic::util::cache::NoCacheableFactory', org::allbinary::logic::util::cache::NoCacheableFactory);

