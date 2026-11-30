# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileData;
my $jsf_GenericProfileData__NAME = 'GENERIC_PROFILE_NAME';

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileData;
        $jci_GenericProfileData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData.jclinit; $jsf_GenericProfileData__NAME }

    method initFields_GenericProfileData() {
        self;
    }
    method jinit_GenericProfileData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData);

