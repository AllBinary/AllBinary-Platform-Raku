# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionData;
my $jsf_GenericProfileActionData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_NAME';
my $jsf_GenericProfileActionData__SCRIPT = 'GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT';

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionData or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionData;
        $jci_GenericProfileActionData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionData or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData.jclinit; $jsf_GenericProfileActionData__NAME }
    method jsget_SCRIPT() is rw { $jci_GenericProfileActionData or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData.jclinit; $jsf_GenericProfileActionData__SCRIPT }

    method initFields_GenericProfileActionData() {
        self;
    }
    method jinit_GenericProfileActionData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData);

