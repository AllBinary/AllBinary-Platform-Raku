# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_UsbInterface;

role org::allbinary::logic::system::hardware::components::interfaces::UsbInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::UsbInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UsbInterface;
        $jci_UsbInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::UsbInterface', org::allbinary::logic::system::hardware::components::interfaces::UsbInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::UsbInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::UsbInterface_jstatics);

