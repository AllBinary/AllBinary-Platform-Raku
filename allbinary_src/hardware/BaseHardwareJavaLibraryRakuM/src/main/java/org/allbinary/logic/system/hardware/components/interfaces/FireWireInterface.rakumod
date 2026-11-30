# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_FireWireInterface;

role org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_FireWireInterface;
        $jci_FireWireInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface', org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::FireWireInterface_jstatics);

