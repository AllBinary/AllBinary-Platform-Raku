# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware
use v6.d;
need JR;
need java::lang::Object;
my $jci_HardwareFactoryInterface;

role org::allbinary::logic::system::hardware::HardwareFactoryInterface {
}

class org::allbinary::logic::system::hardware::HardwareFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_HardwareFactoryInterface;
        $jci_HardwareFactoryInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::HardwareFactoryInterface', org::allbinary::logic::system::hardware::HardwareFactoryInterface);
JR.register('org::allbinary::logic::system::hardware::HardwareFactoryInterface_jstatics', org::allbinary::logic::system::hardware::HardwareFactoryInterface_jstatics);

