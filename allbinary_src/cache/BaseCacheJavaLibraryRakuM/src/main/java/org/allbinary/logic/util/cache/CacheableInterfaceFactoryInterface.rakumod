# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheableInterfaceFactoryInterface;

role org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface {
}

class org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CacheableInterfaceFactoryInterface;
        $jci_CacheableInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface', org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface);
JR.register('org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface_jstatics', org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface_jstatics);
#jdeclare: getInstance_1

