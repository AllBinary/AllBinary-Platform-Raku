# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseServerInitFileUtil;

class org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil is java::lang::Object {

    submethod TWEAK() { $jci_LicenseServerInitFileUtil or org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseServerInitFileUtil;
        $jci_LicenseServerInitFileUtil = True;
    }

    method initFields_LicenseServerInitFileUtil() {
        self;
    }

    method jinit_LicenseServerInitFileUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseServerInitFileUtil();
        self;
    }
    method init_0() {
    }
    method write_0() {
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil', org::allbinary::logic::system::security::licensing::LicenseServerInitFileUtil);

