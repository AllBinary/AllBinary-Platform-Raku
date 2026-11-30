# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheInterface;
my $jci_PoolInterface;

role org::allbinary::logic::util::cache::PoolInterface does org::allbinary::logic::util::cache::CacheInterface {
}

class org::allbinary::logic::util::cache::PoolInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PoolInterface;
        $jci_PoolInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::PoolInterface', org::allbinary::logic::util::cache::PoolInterface);
JR.register('org::allbinary::logic::util::cache::PoolInterface_jstatics', org::allbinary::logic::util::cache::PoolInterface_jstatics);
#jdeclare: remove_1

