# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeClientInformationData;
my $jsf_AbeClientInformationData__instance = Any;

class org::allbinary::logic::system::security::licensing::AbeClientInformationData is java::lang::Object {
    has $.jf_KEY is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_VERSION is rw = Any;
    has $.jf_SPECIALNAME is rw = Any;
    has $.jf_LICENSEID is rw = Any;
    has $.jf_LICENSE_TYPE is rw = Any;
    has $.jf_PREVIOUSLICENSEID is rw = Any;
    has $.jf_OSNAME is rw = Any;
    has $.jf_OSARCH is rw = Any;
    has $.jf_OSVERSION is rw = Any;
    has $.jf_OS is rw = Any;
    has $.jf_HARDWARE is rw = Any;
    has $.jf_LICENSESERVERS is rw = Any;
    has $.jf_NEWLICENSE is rw = Any;
    has $.jf_ISNEW is rw = Any;
    has $.jf_SPECIAL is rw = Any;

    submethod TWEAK() { $jci_AbeClientInformationData or org::allbinary::logic::system::security::licensing::AbeClientInformationData.jclinit; }

    method jclinit() {
        return if $jci_AbeClientInformationData;
        $jci_AbeClientInformationData = True;
        $jsf_AbeClientInformationData__instance = JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationData').new.jinit_AbeClientInformationData_0();
    }
    method jsget_instance() is rw { $jci_AbeClientInformationData or org::allbinary::logic::system::security::licensing::AbeClientInformationData.jclinit; $jsf_AbeClientInformationData__instance }

    method initFields_AbeClientInformationData() {
        $!jf_KEY = 'KEY';
        $!jf_NAME = 'NAME';
        $!jf_VERSION = 'VERSION';
        $!jf_SPECIALNAME = 'SPECIALNAME';
        $!jf_LICENSEID = 'LICENSEID';
        $!jf_LICENSE_TYPE = 'LICENSETYPE';
        $!jf_PREVIOUSLICENSEID = 'PREVIOUSLICENSEID';
        $!jf_OSNAME = 'OSNAME';
        $!jf_OSARCH = 'OSARCH';
        $!jf_OSVERSION = 'OSVERSION';
        $!jf_OS = 'OS';
        $!jf_HARDWARE = 'HARDWARE';
        $!jf_LICENSESERVERS = 'LICENSESERVERS';
        $!jf_NEWLICENSE = 'NEWLICENSE';
        $!jf_ISNEW = 'ISNEW';
        $!jf_SPECIAL = 'SPECIAL';
        self;
    }
    method getInstance_0() {
        $jci_AbeClientInformationData or org::allbinary::logic::system::security::licensing::AbeClientInformationData.jclinit;
        return $jsf_AbeClientInformationData__instance;
    }
    method jinit_AbeClientInformationData_0() {
        self.jinit_Object_0();
        self.initFields_AbeClientInformationData();
        self;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::AbeClientInformationData', org::allbinary::logic::system::security::licensing::AbeClientInformationData);

