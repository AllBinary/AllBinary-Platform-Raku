# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_LinuxHardware;

class org::allbinary::logic::system::hardware::linux::LinuxHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {

    submethod TWEAK() { $jci_LinuxHardware or org::allbinary::logic::system::hardware::linux::LinuxHardware.jclinit; }

    method jclinit() {
        return if $jci_LinuxHardware;
        $jci_LinuxHardware = True;
    }

    method initFields_LinuxHardware() {
        self;
    }
    method jinit_LinuxHardware_0() {
        self.jinit_Object_0();
        self.initFields_LinuxHardware();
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
    method isNextHardware_1($nextLine is copy) {
        return False;
    }
}


JR.register('org::allbinary::logic::system::hardware::linux::LinuxHardware', org::allbinary::logic::system::hardware::linux::LinuxHardware);

