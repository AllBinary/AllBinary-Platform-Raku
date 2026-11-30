# Generated Code Do Not Modify
# package org.allbinary.logic.system.os.windows
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::os::GenericOperatingSystem;
my $jci_WindowsOS;

class org::allbinary::logic::system::os::windows::WindowsOS is org::allbinary::logic::system::os::GenericOperatingSystem {

    submethod TWEAK() { $jci_WindowsOS or org::allbinary::logic::system::os::windows::WindowsOS.jclinit; }

    method jclinit() {
        return if $jci_WindowsOS;
        $jci_WindowsOS = True;
        org::allbinary::logic::system::os::GenericOperatingSystem.jclinit;
    }

    method initFields_WindowsOS() {
        self;
    }
    method jinit_WindowsOS_0() {
        self.jinit_GenericOperatingSystem_0();
        self.initFields_WindowsOS();
        self.jf_scalable = True;
        self;
    }
    method isAutoHide_0() {
        return True;
    }
}


JR.register('org::allbinary::logic::system::os::windows::WindowsOS', org::allbinary::logic::system::os::windows::WindowsOS);

