# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.android
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
my $jci_UnknownHardware;

class org::allbinary::logic::system::hardware::components::android::UnknownHardware is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_UnknownHardware or org::allbinary::logic::system::hardware::components::android::UnknownHardware.jclinit; }

    method jclinit() {
        return if $jci_UnknownHardware;
        $jci_UnknownHardware = True;
    }

    method initFields_UnknownHardware() {
        self;
    }
    method jinit_UnknownHardware_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_UnknownHardware();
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


JR.register('org::allbinary::logic::system::hardware::components::android::UnknownHardware', org::allbinary::logic::system::hardware::components::android::UnknownHardware);

