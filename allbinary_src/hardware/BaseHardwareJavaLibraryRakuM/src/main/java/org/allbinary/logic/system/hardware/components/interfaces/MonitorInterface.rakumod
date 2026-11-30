# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_MonitorInterface;

role org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MonitorInterface;
        $jci_MonitorInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface', org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::MonitorInterface_jstatics);

