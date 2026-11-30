# Generated Code Do Not Modify
# package org.allbinary.logic.system.os
use v6.d;
need JR;
need java::lang::Object;
my $jci_OperatingSystems;
my $jsf_OperatingSystems__instance = Any;

class org::allbinary::logic::system::os::OperatingSystems is java::lang::Object {
    has $.jf_LINUX is rw = Any;
    has $.jf_WINDOWS is rw = Any;
    has $.jf_SOLARIS is rw = Any;
    has $.jf_WINDOWS2000 is rw = Any;
    has $.jf_WINDOWS_NT is rw = Any;
    has $.jf_WINDOWS_10 is rw = Any;
    has $.jf_WINDOWS_11 is rw = Any;
    has $.jf_WINDOWS_VISTA is rw = Any;
    has $.jf_WINDOWS_XP is rw = Any;
    has $.jf_ANDROID is rw = Any;
    has $.jf_HARMONY is rw = Any;
    has $.jf_unknownSpecificOSAllowed is rw = False;

    submethod TWEAK() { $jci_OperatingSystems or org::allbinary::logic::system::os::OperatingSystems.jclinit; }

    method jclinit() {
        return if $jci_OperatingSystems;
        $jci_OperatingSystems = True;
        $jsf_OperatingSystems__instance = JR.c('org::allbinary::logic::system::os::OperatingSystems').new.jinit_OperatingSystems_0();
    }
    method jsget_instance() is rw { $jci_OperatingSystems or org::allbinary::logic::system::os::OperatingSystems.jclinit; $jsf_OperatingSystems__instance }

    method initFields_OperatingSystems() {
        $!jf_LINUX = 'Linux';
        $!jf_WINDOWS = 'Windows';
        $!jf_SOLARIS = 'Solaris';
        $!jf_WINDOWS2000 = 'Windows 2000';
        $!jf_WINDOWS_NT = 'Windows NT';
        $!jf_WINDOWS_10 = 'Windows 10';
        $!jf_WINDOWS_11 = 'Windows 11';
        $!jf_WINDOWS_VISTA = 'Windows Vista';
        $!jf_WINDOWS_XP = 'Windows XP';
        $!jf_ANDROID = $!jf_LINUX;
        $!jf_HARMONY = 'HarmonyOS';
        $!jf_unknownSpecificOSAllowed = True;
        self;
    }
    method jinit_OperatingSystems_0() {
        self.jinit_Object_0();
        self.initFields_OperatingSystems();
        self;
    }
    method isUnknownSpecificOSAllowed_0() {
        return $!jf_unknownSpecificOSAllowed;
    }
    method setUnknownSpecificOSAllowed_1($aUnknownSpecificOSAllowed is copy) {
        $!jf_unknownSpecificOSAllowed = $aUnknownSpecificOSAllowed;
    }
    method getInstance_0() {
        $jci_OperatingSystems or org::allbinary::logic::system::os::OperatingSystems.jclinit;
        return $jsf_OperatingSystems__instance;
    }
}


JR.register('org::allbinary::logic::system::os::OperatingSystems', org::allbinary::logic::system::os::OperatingSystems);

