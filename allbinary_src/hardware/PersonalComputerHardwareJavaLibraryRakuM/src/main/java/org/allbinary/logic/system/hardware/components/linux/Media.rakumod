# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::MediaInterface;
my $jci_Media;

class org::allbinary::logic::system::hardware::components::linux::Media is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::MediaInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Media or org::allbinary::logic::system::hardware::components::linux::Media.jclinit; }

    method jclinit() {
        return if $jci_Media;
        $jci_Media = True;
    }

    method initFields_Media() {
        self;
    }
    method jinit_Media_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Media();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Media', org::allbinary::logic::system::hardware::components::linux::Media);

