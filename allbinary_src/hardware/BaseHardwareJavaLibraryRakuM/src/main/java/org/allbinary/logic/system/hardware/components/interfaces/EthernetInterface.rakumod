# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_EthernetInterface;

role org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_EthernetInterface;
        $jci_EthernetInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface', org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::EthernetInterface_jstatics);

