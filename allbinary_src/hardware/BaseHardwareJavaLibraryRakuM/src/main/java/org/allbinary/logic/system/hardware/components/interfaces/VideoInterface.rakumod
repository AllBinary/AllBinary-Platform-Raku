# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_VideoInterface;

role org::allbinary::logic::system::hardware::components::interfaces::VideoInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::VideoInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VideoInterface;
        $jci_VideoInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::VideoInterface', org::allbinary::logic::system::hardware::components::interfaces::VideoInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::VideoInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::VideoInterface_jstatics);

