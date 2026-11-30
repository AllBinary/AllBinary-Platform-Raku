# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface;
my $jci_Bridge;

class org::allbinary::logic::system::hardware::components::linux::Bridge is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Bridge or org::allbinary::logic::system::hardware::components::linux::Bridge.jclinit; }

    method jclinit() {
        return if $jci_Bridge;
        $jci_Bridge = True;
    }

    method initFields_Bridge() {
        self;
    }
    method jinit_Bridge_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Bridge();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Bridge', org::allbinary::logic::system::hardware::components::linux::Bridge);

