# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.windows
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_WindowsHardware;

class org::allbinary::logic::system::hardware::windows::WindowsHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {

    submethod TWEAK() { $jci_WindowsHardware or org::allbinary::logic::system::hardware::windows::WindowsHardware.jclinit; }

    method jclinit() {
        return if $jci_WindowsHardware;
        $jci_WindowsHardware = True;
    }

    method initFields_WindowsHardware() {
        self;
    }
    method jinit_WindowsHardware_0() {
        self.jinit_Object_0();
        self.initFields_WindowsHardware();
        self;
    }
    method getMultimedia_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getBridge_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getCpu_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getEthernet_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getFireWire_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHardDriveController_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getHardDrive_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getMachineAccessControlAddress_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getMonitor_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getUsb_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getVideo_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getComponent_1($index is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method compareTo_1($hardwareInterface is copy) {
        return True;
    }
    method difference_1($hardwareInterface is copy) {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
}


JR.register('org::allbinary::logic::system::hardware::windows::WindowsHardware', org::allbinary::logic::system::hardware::windows::WindowsHardware);

