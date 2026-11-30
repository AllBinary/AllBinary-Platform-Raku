# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_AutomaticCacheInterfaceFactory;

class org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_AutomaticCacheInterfaceFactory or org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_AutomaticCacheInterfaceFactory;
        $jci_AutomaticCacheInterfaceFactory = True;
    }

    method initFields_AutomaticCacheInterfaceFactory() {
        self;
    }
    method jinit_AutomaticCacheInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_AutomaticCacheInterfaceFactory();
        self;
    }
    method getInstance_3($cacheableInterfaceFactoryInterface is copy, $cacheType is copy, $cachePolicy is copy) {
        $jci_AutomaticCacheInterfaceFactory or org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory.jclinit;
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No such ') ~ JR.s($cacheType.toString_0()))));
    }
}


JR.register('org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory', org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory);

