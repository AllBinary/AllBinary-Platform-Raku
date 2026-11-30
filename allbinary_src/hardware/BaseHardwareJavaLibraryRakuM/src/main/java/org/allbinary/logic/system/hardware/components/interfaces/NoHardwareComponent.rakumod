# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
my $jci_NoHardwareComponent;
my $jsf_NoHardwareComponent__instance = Any;

class org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface {

    submethod TWEAK() { $jci_NoHardwareComponent or org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent.jclinit; }

    method jclinit() {
        return if $jci_NoHardwareComponent;
        $jci_NoHardwareComponent = True;
        $jsf_NoHardwareComponent__instance = JR.c('org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent').new.jinit_NoHardwareComponent_0();
    }
    method jsget_instance() is rw { $jci_NoHardwareComponent or org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent.jclinit; $jsf_NoHardwareComponent__instance }

    method initFields_NoHardwareComponent() {
        self;
    }

    method jinit_NoHardwareComponent_0() {
        self.jinit_Object_0();
        self.initFields_NoHardwareComponent();
        self;
    }
    method getInstance_0() {
        $jci_NoHardwareComponent or org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent.jclinit;
        return $jsf_NoHardwareComponent__instance;
    }
    method compareTo_1($componentInterface is copy) {
        if ((JR.same(self, $componentInterface))) {
            return True;
        }
        return False;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent', org::allbinary::logic::system::hardware::components::interfaces::NoHardwareComponent);

