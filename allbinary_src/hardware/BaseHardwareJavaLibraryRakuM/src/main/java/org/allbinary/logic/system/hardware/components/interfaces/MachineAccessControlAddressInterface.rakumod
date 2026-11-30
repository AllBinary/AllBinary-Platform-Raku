# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_MachineAccessControlAddressInterface;

role org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MachineAccessControlAddressInterface;
        $jci_MachineAccessControlAddressInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface', org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface_jstatics);

