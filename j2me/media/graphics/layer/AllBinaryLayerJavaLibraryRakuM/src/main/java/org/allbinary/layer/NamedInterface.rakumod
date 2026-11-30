# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_NamedInterface;

role org::allbinary::layer::NamedInterface {
}

class org::allbinary::layer::NamedInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_NamedInterface;
        $jci_NamedInterface = True;
    }
    
}


JR.register('org::allbinary::layer::NamedInterface', org::allbinary::layer::NamedInterface);
JR.register('org::allbinary::layer::NamedInterface_jstatics', org::allbinary::layer::NamedInterface_jstatics);
#jdeclare: getName_0

