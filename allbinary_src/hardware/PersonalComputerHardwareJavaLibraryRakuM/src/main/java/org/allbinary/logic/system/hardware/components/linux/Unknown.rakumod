# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
my $jci_Unknown;

class org::allbinary::logic::system::hardware::components::linux::Unknown is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Unknown or org::allbinary::logic::system::hardware::components::linux::Unknown.jclinit; }

    method jclinit() {
        return if $jci_Unknown;
        $jci_Unknown = True;
    }

    method initFields_Unknown() {
        self;
    }
    method jinit_Unknown_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Unknown();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Unknown', org::allbinary::logic::system::hardware::components::linux::Unknown);

