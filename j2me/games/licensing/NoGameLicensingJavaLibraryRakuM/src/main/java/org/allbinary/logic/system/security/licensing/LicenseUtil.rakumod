# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseUtil;
my $jsf_LicenseUtil__instance = Any;

class org::allbinary::logic::system::security::licensing::LicenseUtil is java::lang::Object {

    submethod TWEAK() { $jci_LicenseUtil or org::allbinary::logic::system::security::licensing::LicenseUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseUtil;
        $jci_LicenseUtil = True;
        $jsf_LicenseUtil__instance = JR.c('org::allbinary::logic::system::security::licensing::LicenseUtil').new.jinit_LicenseUtil_0();
    }
    method jsget_instance() is rw { $jci_LicenseUtil or org::allbinary::logic::system::security::licensing::LicenseUtil.jclinit; $jsf_LicenseUtil__instance }

    method initFields_LicenseUtil() {
        self;
    }

    method jinit_LicenseUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseUtil();
        self;
    }
    method getInstance_0() {
        $jci_LicenseUtil or org::allbinary::logic::system::security::licensing::LicenseUtil.jclinit;
        return $jsf_LicenseUtil__instance;
    }
    method init_0() {
    }
    method isRunning_0() {
        return False;
    }
    method setRunning_1($running is copy) {
    }
    method shouldWait_1($commandListener is copy) {
        return self.isRunning_0();
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseUtil', org::allbinary::logic::system::security::licensing::LicenseUtil);

