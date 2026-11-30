# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface;
my $jci_Ethernet;

class org::allbinary::logic::system::hardware::components::linux::Ethernet is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Ethernet or org::allbinary::logic::system::hardware::components::linux::Ethernet.jclinit; }

    method jclinit() {
        return if $jci_Ethernet;
        $jci_Ethernet = True;
    }

    method initFields_Ethernet() {
        self;
    }
    method jinit_Ethernet_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Ethernet();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Ethernet', org::allbinary::logic::system::hardware::components::linux::Ethernet);

