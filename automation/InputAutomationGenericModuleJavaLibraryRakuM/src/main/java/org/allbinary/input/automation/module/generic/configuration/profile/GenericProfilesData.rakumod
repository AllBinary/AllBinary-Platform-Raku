# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfilesData;
my $jsf_GenericProfilesData__NAME = 'GENERIC_PROFILES_NAME';

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfilesData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfilesData;
        $jci_GenericProfilesData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfilesData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData.jclinit; $jsf_GenericProfilesData__NAME }

    method initFields_GenericProfilesData() {
        self;
    }
    method jinit_GenericProfilesData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfilesData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData);

