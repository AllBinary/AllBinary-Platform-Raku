# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_BridgeInterface;

role org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BridgeInterface;
        $jci_BridgeInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface', org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::BridgeInterface_jstatics);

