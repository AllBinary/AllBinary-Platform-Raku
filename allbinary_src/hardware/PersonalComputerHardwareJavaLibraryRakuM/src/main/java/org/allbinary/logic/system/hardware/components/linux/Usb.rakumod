# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::UsbInterface;
my $jci_Usb;

class org::allbinary::logic::system::hardware::components::linux::Usb is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::UsbInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Usb or org::allbinary::logic::system::hardware::components::linux::Usb.jclinit; }

    method jclinit() {
        return if $jci_Usb;
        $jci_Usb = True;
    }

    method initFields_Usb() {
        self;
    }
    method jinit_Usb_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Usb();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Usb', org::allbinary::logic::system::hardware::components::linux::Usb);

