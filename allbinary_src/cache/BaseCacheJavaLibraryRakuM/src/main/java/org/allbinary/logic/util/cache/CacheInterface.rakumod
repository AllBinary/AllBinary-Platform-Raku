# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheInterface;

role org::allbinary::logic::util::cache::CacheInterface {
}

class org::allbinary::logic::util::cache::CacheInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CacheInterface;
        $jci_CacheInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::logic::util::cache::CacheInterface', org::allbinary::logic::util::cache::CacheInterface);
JR.register('org::allbinary::logic::util::cache::CacheInterface_jstatics', org::allbinary::logic::util::cache::CacheInterface_jstatics);
#jdeclare: add_1 addArray_1 clear_0

