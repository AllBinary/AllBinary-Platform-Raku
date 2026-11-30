# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::security::licensing::AbeLicenseInterface;
my $jci_AbeNoLicense;
my $jsf_AbeNoLicense__abeNoLicense = Any;

class org::allbinary::logic::system::security::licensing::AbeNoLicense is java::lang::Object does org::allbinary::logic::system::security::licensing::AbeLicenseInterface {
    has $.jf_serverVector is rw = Any;

    submethod TWEAK() { $jci_AbeNoLicense or org::allbinary::logic::system::security::licensing::AbeNoLicense.jclinit; }

    method jclinit() {
        return if $jci_AbeNoLicense;
        $jci_AbeNoLicense = True;
        $jsf_AbeNoLicense__abeNoLicense = JR.c('org::allbinary::logic::system::security::licensing::AbeNoLicense').new.jinit_AbeNoLicense_0();
    }
    method jsget_abeNoLicense() is rw { $jci_AbeNoLicense or org::allbinary::logic::system::security::licensing::AbeNoLicense.jclinit; $jsf_AbeNoLicense__abeNoLicense }

    method initFields_AbeNoLicense() {
        $!jf_serverVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_AbeNoLicense_0() {
        self.jinit_Object_0();
        self.initFields_AbeNoLicense();
        self;
    }
    method getInstance_0() {
        $jci_AbeNoLicense or org::allbinary::logic::system::security::licensing::AbeNoLicense.jclinit;
        return $jsf_AbeNoLicense__abeNoLicense;
    }
    method hasKey_0() {
        return False;
    }
    method getKey_1($keyName is copy) {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getLicenseId_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getSpecial_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getServers_0() {
        return $!jf_serverVector;
    }
    method isValid_0() {
        return False;
    }
    method getLicenseType_0() {
        return JR.c('org::allbinary::logic::system::security::licensing::LicenseTypeFactory').getInstance_0().jf_UNKNOWN;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::AbeNoLicense', org::allbinary::logic::system::security::licensing::AbeNoLicense);

