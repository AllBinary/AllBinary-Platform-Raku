# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardDriveControllerInterface;

role org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HardDriveControllerInterface;
        $jci_HardDriveControllerInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface', org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface_jstatics);

