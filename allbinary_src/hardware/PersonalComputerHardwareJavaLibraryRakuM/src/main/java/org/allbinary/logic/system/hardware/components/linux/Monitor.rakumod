# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface;
need org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface;
my $jci_Monitor;

class org::allbinary::logic::system::hardware::components::linux::Monitor is java::lang::Object does org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface does org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface {
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_Monitor or org::allbinary::logic::system::hardware::components::linux::Monitor.jclinit; }

    method jclinit() {
        return if $jci_Monitor;
        $jci_Monitor = True;
    }

    method initFields_Monitor() {
        self;
    }
    method jinit_Monitor_1($data is copy) {
        self.jinit_Object_0();
        self.initFields_Monitor();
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


JR.register('org::allbinary::logic::system::hardware::components::linux::Monitor', org::allbinary::logic::system::hardware::components::linux::Monitor);

