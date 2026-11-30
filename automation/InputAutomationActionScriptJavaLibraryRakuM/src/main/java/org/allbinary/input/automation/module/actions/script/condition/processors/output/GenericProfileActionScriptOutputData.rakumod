# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionScriptOutputData;
my $jsf_GenericProfileActionScriptOutputData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME';
my $jsf_GenericProfileActionScriptOutputData__TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE';

class org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptOutputData;
        $jci_GenericProfileActionScriptOutputData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData.jclinit; $jsf_GenericProfileActionScriptOutputData__NAME }
    method jsget_TYPE() is rw { $jci_GenericProfileActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData.jclinit; $jsf_GenericProfileActionScriptOutputData__TYPE }

    method initFields_GenericProfileActionScriptOutputData() {
        self;
    }
    method jinit_GenericProfileActionScriptOutputData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionScriptOutputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData', org::allbinary::input::automation::module::actions::script::condition::processors::output::GenericProfileActionScriptOutputData);

