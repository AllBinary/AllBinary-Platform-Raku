# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::AutomaticCacheInterface;
my $jci_J2SECacheInterface;

role org::allbinary::logic::util::cache::J2SECacheInterface does org::allbinary::logic::util::cache::AutomaticCacheInterface {
}

class org::allbinary::logic::util::cache::J2SECacheInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_J2SECacheInterface;
        $jci_J2SECacheInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::J2SECacheInterface', org::allbinary::logic::util::cache::J2SECacheInterface);
JR.register('org::allbinary::logic::util::cache::J2SECacheInterface_jstatics', org::allbinary::logic::util::cache::J2SECacheInterface_jstatics);
#jdeclare: keySet_0

