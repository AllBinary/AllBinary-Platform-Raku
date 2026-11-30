# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::VideoInterface;
my $jci_PCI;

class org::allbinary::logic::system::hardware::components::linux::PCI is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::VideoInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_PCI or org::allbinary::logic::system::hardware::components::linux::PCI.jclinit; }

    method jclinit() {
        return if $jci_PCI;
        $jci_PCI = True;
    }

    method initFields_PCI() {
        self;
    }
    method jinit_PCI_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_PCI();
        $!jf_data = $data;
        self;
    }
    method compareTo_1($componentInterface is copy) {
        return True;
    }
    method toString_0() {
        return $!jf_data;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::linux::PCI', org::allbinary::logic::system::hardware::components::linux::PCI);

