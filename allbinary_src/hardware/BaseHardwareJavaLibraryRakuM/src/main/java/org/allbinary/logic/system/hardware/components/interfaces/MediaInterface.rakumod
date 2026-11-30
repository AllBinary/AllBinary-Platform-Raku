# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.interfaces
use v6.d;
need JR;
need java::lang::Object;
my $jci_MediaInterface;

role org::allbinary::logic::system::hardware::components::interfaces::MediaInterface {
}

class org::allbinary::logic::system::hardware::components::interfaces::MediaInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_MediaInterface;
        $jci_MediaInterface = True;
    }
}


JR.register('org::allbinary::logic::system::hardware::components::interfaces::MediaInterface', org::allbinary::logic::system::hardware::components::interfaces::MediaInterface);
JR.register('org::allbinary::logic::system::hardware::components::interfaces::MediaInterface_jstatics', org::allbinary::logic::system::hardware::components::interfaces::MediaInterface_jstatics);

