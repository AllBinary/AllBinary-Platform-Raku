# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::CacheInterface;
my $jci_AutomaticCacheInterface;

role org::allbinary::logic::util::cache::AutomaticCacheInterface does org::allbinary::logic::util::cache::CacheInterface {
}

class org::allbinary::logic::util::cache::AutomaticCacheInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AutomaticCacheInterface;
        $jci_AutomaticCacheInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::AutomaticCacheInterface', org::allbinary::logic::util::cache::AutomaticCacheInterface);
JR.register('org::allbinary::logic::util::cache::AutomaticCacheInterface_jstatics', org::allbinary::logic::util::cache::AutomaticCacheInterface_jstatics);
#jdeclare: get_1

