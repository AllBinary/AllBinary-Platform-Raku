# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareInterface;

role org::allbinary::logic::system::hardware::HardwareInterface {
}

class org::allbinary::logic::system::hardware::HardwareInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HardwareInterface;
        $jci_HardwareInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::logic::system::hardware::HardwareInterface', org::allbinary::logic::system::hardware::HardwareInterface);
JR.register('org::allbinary::logic::system::hardware::HardwareInterface_jstatics', org::allbinary::logic::system::hardware::HardwareInterface_jstatics);
#jdeclare: getComponent_1 toString_0 compareTo_1 difference_1

