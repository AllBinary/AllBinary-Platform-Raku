# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_DirectionCompositeInterface;

role org::allbinary::direction::DirectionCompositeInterface {
}

class org::allbinary::direction::DirectionCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DirectionCompositeInterface;
        $jci_DirectionCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::direction::DirectionCompositeInterface', org::allbinary::direction::DirectionCompositeInterface);
JR.register('org::allbinary::direction::DirectionCompositeInterface_jstatics', org::allbinary::direction::DirectionCompositeInterface_jstatics);
#jdeclare: getDirection_0

