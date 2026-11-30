# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.solaris
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::GenericOperatingSystem;
my $jci_SolarisOS;

class org::allbinary::logic::system::os::solaris::SolarisOS is org::allbinary::logic::system::os::GenericOperatingSystem {

    submethod TWEAK() { $jci_SolarisOS or org::allbinary::logic::system::os::solaris::SolarisOS.jclinit; }

    method jclinit() {
        return if $jci_SolarisOS;
        $jci_SolarisOS = True;
        org::allbinary::logic::system::os::GenericOperatingSystem.jclinit;
    }

    method initFields_SolarisOS() {
        self;
    }
    method jinit_SolarisOS_0() {
        self.jinit_GenericOperatingSystem_0();
        self.initFields_SolarisOS();
        self.jf_scalable = True;
        self;
    }
    method isAutoHide_0() {
        return True;
    }
}


JR.register('org::allbinary::logic::system::os::solaris::SolarisOS', org::allbinary::logic::system::os::solaris::SolarisOS);

