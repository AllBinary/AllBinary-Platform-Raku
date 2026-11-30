# Generated Code Do Not Modify
# package org.allbinary.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_InitInterface;

role org::allbinary::init::InitInterface {
}

class org::allbinary::init::InitInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InitInterface;
        $jci_InitInterface = True;
    }
    
}


JR.register('org::allbinary::init::InitInterface', org::allbinary::init::InitInterface);
JR.register('org::allbinary::init::InitInterface_jstatics', org::allbinary::init::InitInterface_jstatics);
#jdeclare: init_0

