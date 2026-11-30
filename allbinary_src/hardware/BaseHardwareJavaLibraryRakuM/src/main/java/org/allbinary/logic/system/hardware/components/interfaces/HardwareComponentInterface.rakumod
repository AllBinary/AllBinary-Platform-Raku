# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareComponentInterface;

role org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HardwareComponentInterface;
        $jci_HardwareComponentInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface', org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface_jstatics);
#jdeclare: compareTo_1 toString_0

