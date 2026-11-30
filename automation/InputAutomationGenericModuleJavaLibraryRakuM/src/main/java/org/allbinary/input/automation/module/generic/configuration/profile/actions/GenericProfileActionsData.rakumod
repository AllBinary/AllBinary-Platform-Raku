# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionsData;
my $jsf_GenericProfileActionsData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME';

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionsData or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionsData;
        $jci_GenericProfileActionsData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionsData or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData.jclinit; $jsf_GenericProfileActionsData__NAME }

    method initFields_GenericProfileActionsData() {
        self;
    }
    method jinit_GenericProfileActionsData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionsData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData);

