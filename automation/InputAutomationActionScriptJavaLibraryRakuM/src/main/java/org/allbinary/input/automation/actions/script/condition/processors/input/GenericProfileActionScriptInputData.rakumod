# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionScriptInputData;
my $jsf_GenericProfileActionScriptInputData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME';
my $jsf_GenericProfileActionScriptInputData__TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE';
my $jsf_GenericProfileActionScriptInputData__DELAY = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY';

class org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptInputData;
        $jci_GenericProfileActionScriptInputData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData.jclinit; $jsf_GenericProfileActionScriptInputData__NAME }
    method jsget_TYPE() is rw { $jci_GenericProfileActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData.jclinit; $jsf_GenericProfileActionScriptInputData__TYPE }
    method jsget_DELAY() is rw { $jci_GenericProfileActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData.jclinit; $jsf_GenericProfileActionScriptInputData__DELAY }

    method initFields_GenericProfileActionScriptInputData() {
        self;
    }
    method jinit_GenericProfileActionScriptInputData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionScriptInputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData);

