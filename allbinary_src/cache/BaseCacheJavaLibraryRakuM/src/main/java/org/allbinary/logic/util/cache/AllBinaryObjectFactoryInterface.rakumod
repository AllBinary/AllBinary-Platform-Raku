# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryObjectFactoryInterface;

role org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface {
}

class org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AllBinaryObjectFactoryInterface;
        $jci_AllBinaryObjectFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface', org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface);
JR.register('org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface_jstatics', org::allbinary::logic::util::cache::AllBinaryObjectFactoryInterface_jstatics);
#jdeclare: getInstance_0

