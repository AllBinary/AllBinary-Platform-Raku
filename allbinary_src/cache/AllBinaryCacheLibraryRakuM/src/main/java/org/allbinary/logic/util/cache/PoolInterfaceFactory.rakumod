# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_PoolInterfaceFactory;

class org::allbinary::logic::util::cache::PoolInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_PoolInterfaceFactory or org::allbinary::logic::util::cache::PoolInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_PoolInterfaceFactory;
        $jci_PoolInterfaceFactory = True;
    }

    method initFields_PoolInterfaceFactory() {
        self;
    }
    method jinit_PoolInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_PoolInterfaceFactory();
        self;
    }
    method getInstance_3($cacheableInterfaceFactoryInterface is copy, $poolType is copy, $cachePolicy is copy) {
        $jci_PoolInterfaceFactory or org::allbinary::logic::util::cache::PoolInterfaceFactory.jclinit;
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such PoolType: ') ~ JR.s($poolType.toString_0()))));
    }
}


JR.register('org::allbinary::logic::util::cache::PoolInterfaceFactory', org::allbinary::logic::util::cache::PoolInterfaceFactory);

