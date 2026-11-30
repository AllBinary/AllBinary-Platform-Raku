# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_CacheableInterface;

role org::allbinary::logic::util::cache::CacheableInterface {
}

class org::allbinary::logic::util::cache::CacheableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CacheableInterface;
        $jci_CacheableInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::CacheableInterface', org::allbinary::logic::util::cache::CacheableInterface);
JR.register('org::allbinary::logic::util::cache::CacheableInterface_jstatics', org::allbinary::logic::util::cache::CacheableInterface_jstatics);
#jdeclare: getKey_0

