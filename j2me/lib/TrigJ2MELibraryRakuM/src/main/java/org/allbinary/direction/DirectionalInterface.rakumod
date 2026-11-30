# Generated Code Do Not Modify
# package org.allbinary.direction
use v6.d;
need JR;
need java::lang::Object;
my $jci_DirectionalInterface;

role org::allbinary::direction::DirectionalInterface {
}

class org::allbinary::direction::DirectionalInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DirectionalInterface;
        $jci_DirectionalInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::direction::DirectionalInterface', org::allbinary::direction::DirectionalInterface);
JR.register('org::allbinary::direction::DirectionalInterface_jstatics', org::allbinary::direction::DirectionalInterface_jstatics);
#jdeclare: setFrameByDirection_1 setFrameToAngle_1 adjustFrameToAngle_1 adjustFrame_1

