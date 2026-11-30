# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardDriveInterface;

role org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HardDriveInterface;
        $jci_HardDriveInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface', org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::HardDriveInterface_jstatics);

