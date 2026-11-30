# Generated Code Do Not Modify
# package org.allbinary.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_UpdateInterface;

role org::allbinary::init::UpdateInterface {
}

class org::allbinary::init::UpdateInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UpdateInterface;
        $jci_UpdateInterface = True;
    }
    
}


JR.register('org::allbinary::init::UpdateInterface', org::allbinary::init::UpdateInterface);
JR.register('org::allbinary::init::UpdateInterface_jstatics', org::allbinary::init::UpdateInterface_jstatics);
#jdeclare: update_0

