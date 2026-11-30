# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_DirectionalCompositeInterface;

role org::allbinary::direction::DirectionalCompositeInterface {
}

class org::allbinary::direction::DirectionalCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DirectionalCompositeInterface;
        $jci_DirectionalCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::direction::DirectionalCompositeInterface', org::allbinary::direction::DirectionalCompositeInterface);
JR.register('org::allbinary::direction::DirectionalCompositeInterface_jstatics', org::allbinary::direction::DirectionalCompositeInterface_jstatics);
#jdeclare: getDirectionalInterface_0

