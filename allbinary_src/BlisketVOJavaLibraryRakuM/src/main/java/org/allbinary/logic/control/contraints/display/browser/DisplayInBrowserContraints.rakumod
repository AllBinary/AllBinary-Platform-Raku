# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.display.browser
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsInterface;
my $jci_DisplayInBrowserContraints;

class org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints is java::lang::Object does org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsInterface {
    has $.jf_frameable is rw = False;
    has $.jf_mountable is rw = False;
    has $.jf_quickFrameable is rw = False;
    has $.jf_mountedLink is rw = Any;

    submethod TWEAK() { $jci_DisplayInBrowserContraints or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints.jclinit; }

    method jclinit() {
        return if $jci_DisplayInBrowserContraints;
        $jci_DisplayInBrowserContraints = True;
    }

    method initFields_DisplayInBrowserContraints() {
        self;
    }
    method jinit_DisplayInBrowserContraints_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_DisplayInBrowserContraints();
        self;
    }
    method isMountable_0() {
        return $!jf_mountable;
    }
    method setMountable_1($mountable is copy) {
        $!jf_mountable = $mountable;
    }
    method isFrameable_0() {
        return $!jf_frameable;
    }
    method setFrameable_1($frameable is copy) {
        $!jf_frameable = $frameable;
    }
    method isQuickFrameable_0() {
        return $!jf_quickFrameable;
    }
    method setQuickFrameable_1($quickFrameable is copy) {
        $!jf_quickFrameable = $quickFrameable;
    }
    method getMountedLink_0() {
        return $!jf_mountedLink;
    }
    method setMountedLink_1($mountedLink is copy) {
        $!jf_mountedLink = $mountedLink;
    }
}


JR.register('org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints', org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints);

