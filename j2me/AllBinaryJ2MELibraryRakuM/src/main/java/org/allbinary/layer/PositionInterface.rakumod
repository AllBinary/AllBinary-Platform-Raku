# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_PositionInterface;

role org::allbinary::layer::PositionInterface {
}

class org::allbinary::layer::PositionInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PositionInterface;
        $jci_PositionInterface = True;
    }
    
}


JR.register('org::allbinary::layer::PositionInterface', org::allbinary::layer::PositionInterface);
JR.register('org::allbinary::layer::PositionInterface_jstatics', org::allbinary::layer::PositionInterface_jstatics);
#jdeclare: setPosition_3

