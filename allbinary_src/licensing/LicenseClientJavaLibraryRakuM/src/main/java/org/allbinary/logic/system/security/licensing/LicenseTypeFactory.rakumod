# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseTypeFactory;
my $jsf_LicenseTypeFactory__instance = Any;

class org::allbinary::logic::system::security::licensing::LicenseTypeFactory is java::lang::Object {
    has $.jf_UNKNOWN is rw = Any;
    has $.jf_DEMO is rw = Any;
    has $.jf_NORMAL is rw = Any;

    submethod TWEAK() { $jci_LicenseTypeFactory or org::allbinary::logic::system::security::licensing::LicenseTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_LicenseTypeFactory;
        $jci_LicenseTypeFactory = True;
        $jsf_LicenseTypeFactory__instance = JR.c('org::allbinary::logic::system::security::licensing::LicenseTypeFactory').new.jinit_LicenseTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_LicenseTypeFactory or org::allbinary::logic::system::security::licensing::LicenseTypeFactory.jclinit; $jsf_LicenseTypeFactory__instance }

    method initFields_LicenseTypeFactory() {
        $!jf_UNKNOWN = JR.c('org::allbinary::logic::system::security::licensing::LicenseType').new.jinit_LicenseType_1(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UNKNOWN);
        $!jf_DEMO = JR.c('org::allbinary::logic::system::security::licensing::LicenseType').new.jinit_LicenseType_1('Demo');
        $!jf_NORMAL = JR.c('org::allbinary::logic::system::security::licensing::LicenseType').new.jinit_LicenseType_1('Normal');
        self;
    }

    method jinit_LicenseTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_LicenseTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_LicenseTypeFactory or org::allbinary::logic::system::security::licensing::LicenseTypeFactory.jclinit;
        return $jsf_LicenseTypeFactory__instance;
    }
    method getInstance_1($name is copy) {
        if (($!jf_DEMO.getName_0().compareTo_1($name) == 0)) {
            return $!jf_DEMO;
        } elsif (($!jf_NORMAL.getName_0().compareTo_1($name) == 0)) {
            return $!jf_NORMAL;
        }
        return $!jf_UNKNOWN;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicenseTypeFactory', org::allbinary::logic::system::security::licensing::LicenseTypeFactory);

