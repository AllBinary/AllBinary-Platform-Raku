# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface;
my $jci_HardDriveController;

class org::allbinary::logic::system::hardware::components::linux::HardDriveController is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::HardDriveControllerInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_HardDriveController or org::allbinary::logic::system::hardware::components::linux::HardDriveController.jclinit; }

    method jclinit() {
        return if $jci_HardDriveController;
        $jci_HardDriveController = True;
    }

    method initFields_HardDriveController() {
        self;
    }
    method jinit_HardDriveController_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_HardDriveController();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::HardDriveController', org::allbinary::logic::system::hardware::components::linux::HardDriveController);

