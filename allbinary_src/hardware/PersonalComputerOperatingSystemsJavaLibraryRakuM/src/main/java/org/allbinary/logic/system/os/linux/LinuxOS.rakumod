# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.linux
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::GenericOperatingSystem;
my $jci_LinuxOS;

class org::allbinary::logic::system::os::linux::LinuxOS is org::allbinary::logic::system::os::GenericOperatingSystem {

    submethod TWEAK() { $jci_LinuxOS or org::allbinary::logic::system::os::linux::LinuxOS.jclinit; }

    method jclinit() {
        return if $jci_LinuxOS;
        $jci_LinuxOS = True;
        org::allbinary::logic::system::os::GenericOperatingSystem.jclinit;
    }

    method initFields_LinuxOS() {
        self;
    }
    method jinit_LinuxOS_0() {
        self.jinit_GenericOperatingSystem_0();
        self.initFields_LinuxOS();
        self.jf_scalable = True;
        self;
    }
    method isAutoHide_0() {
        return True;
    }
}


JR.register('org::allbinary::logic::system::os::linux::LinuxOS', org::allbinary::logic::system::os::linux::LinuxOS);

