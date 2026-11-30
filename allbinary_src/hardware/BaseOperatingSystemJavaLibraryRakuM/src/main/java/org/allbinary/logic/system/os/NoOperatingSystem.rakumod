# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::GenericOperatingSystem;
my $jci_NoOperatingSystem;
my $jsf_NoOperatingSystem__NO_OPERATING_SYSTEM = Any;

class org::allbinary::logic::system::os::NoOperatingSystem is org::allbinary::logic::system::os::GenericOperatingSystem {

    submethod TWEAK() { $jci_NoOperatingSystem or org::allbinary::logic::system::os::NoOperatingSystem.jclinit; }

    method jclinit() {
        return if $jci_NoOperatingSystem;
        $jci_NoOperatingSystem = True;
        org::allbinary::logic::system::os::GenericOperatingSystem.jclinit;
        $jsf_NoOperatingSystem__NO_OPERATING_SYSTEM = JR.c('org::allbinary::logic::system::os::GenericOperatingSystem').new.jinit_GenericOperatingSystem_0();
    }
    method jsget_NO_OPERATING_SYSTEM() is rw { $jci_NoOperatingSystem or org::allbinary::logic::system::os::NoOperatingSystem.jclinit; $jsf_NoOperatingSystem__NO_OPERATING_SYSTEM }

    method initFields_NoOperatingSystem() {
        self;
    }
    method jinit_NoOperatingSystem_0() {
        self.jinit_GenericOperatingSystem_0();
        self.initFields_NoOperatingSystem();
        self;
    }
}


JR.register('org::allbinary::logic::system::os::NoOperatingSystem', org::allbinary::logic::system::os::NoOperatingSystem);

