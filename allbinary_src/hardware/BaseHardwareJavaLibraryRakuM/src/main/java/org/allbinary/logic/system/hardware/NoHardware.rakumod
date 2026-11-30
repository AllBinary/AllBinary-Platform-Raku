# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::HardwareInterface;
my $jci_NoHardware;
my $jsf_NoHardware__instance = Any;

class org::allbinary::logic::system::hardware::NoHardware is java::lang::Object does org::allbinary::logic::system::hardware::HardwareInterface {

    submethod TWEAK() { $jci_NoHardware or org::allbinary::logic::system::hardware::NoHardware.jclinit; }

    method jclinit() {
        return if $jci_NoHardware;
        $jci_NoHardware = True;
        $jsf_NoHardware__instance = JR.c('org::allbinary::logic::system::hardware::NoHardware').new.jinit_NoHardware_0();
    }
    method jsget_instance() is rw { $jci_NoHardware or org::allbinary::logic::system::hardware::NoHardware.jclinit; $jsf_NoHardware__instance }

    method initFields_NoHardware() {
        self;
    }

    method jinit_NoHardware_0() {
        self.jinit_Object_0();
        self.initFields_NoHardware();
        self;
    }
    method getInstance_0() {
        $jci_NoHardware or org::allbinary::logic::system::hardware::NoHardware.jclinit;
        return $jsf_NoHardware__instance;
    }
    method getComponent_1($index is copy) {
        return JR.c('org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent').getInstance_0();
    }
    method toString_0() {
        return 'No Hardware';
    }
    method compareTo_1($hardwareInterface is copy) {
        return True;
    }
    method difference_1($hardwareInterface is copy) {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
}


JR.register('org::allbinary::logic::system::hardware::NoHardware', org::allbinary::logic::system::hardware::NoHardware);

