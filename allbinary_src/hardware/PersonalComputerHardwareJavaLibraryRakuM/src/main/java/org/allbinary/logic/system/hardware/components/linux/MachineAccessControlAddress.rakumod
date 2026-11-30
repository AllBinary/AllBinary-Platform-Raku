# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface;
my $jci_MachineAccessControlAddress;

class org::allbinary::logic::system::hardware::components::linux::MachineAccessControlAddress is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::MachineAccessControlAddressInterface {

    submethod TWEAK() { $jci_MachineAccessControlAddress or org::allbinary::logic::system::hardware::components::linux::MachineAccessControlAddress.jclinit; }

    method jclinit() {
        return if $jci_MachineAccessControlAddress;
        $jci_MachineAccessControlAddress = True;
    }

    method initFields_MachineAccessControlAddress() {
        self;
    }
    method jinit_MachineAccessControlAddress_0() {
        self.jinit_Object_0();
        self.initFields_MachineAccessControlAddress();
        self;
    }
    method compareTo_1($componentInterface is copy) {
        return True;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::linux::MachineAccessControlAddress', org::allbinary::logic::system::hardware::components::linux::MachineAccessControlAddress);

