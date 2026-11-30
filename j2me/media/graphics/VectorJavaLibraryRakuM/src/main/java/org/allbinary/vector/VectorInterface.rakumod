# Generated Code Do Not Modify
# package org.allbinary.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorInterface;

role org::allbinary::vector::VectorInterface {
}

class org::allbinary::vector::VectorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VectorInterface;
        $jci_VectorInterface = True;
    }
    
    
}


JR.register('org::allbinary::vector::VectorInterface', org::allbinary::vector::VectorInterface);
JR.register('org::allbinary::vector::VectorInterface_jstatics', org::allbinary::vector::VectorInterface_jstatics);
#jdeclare: getPoints_1 setPoints_1

