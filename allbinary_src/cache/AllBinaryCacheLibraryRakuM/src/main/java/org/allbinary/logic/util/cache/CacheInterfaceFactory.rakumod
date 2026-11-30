# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheInterfaceFactory;

class org::allbinary::logic::util::cache::CacheInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_CacheInterfaceFactory or org::allbinary::logic::util::cache::CacheInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_CacheInterfaceFactory;
        $jci_CacheInterfaceFactory = True;
    }

    method initFields_CacheInterfaceFactory() {
        self;
    }
    method jinit_CacheInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_CacheInterfaceFactory();
        self;
    }
    method getInstance_2($cacheType is copy, $cachePolicy is copy) {
        $jci_CacheInterfaceFactory or org::allbinary::logic::util::cache::CacheInterfaceFactory.jclinit;
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No such ') ~ JR.s($cacheType.toString_0()))));
    }
}


JR.register('org::allbinary::logic::util::cache::CacheInterfaceFactory', org::allbinary::logic::util::cache::CacheInterfaceFactory);

