# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionScriptProcessorData;
my $jsf_GenericProfileActionScriptProcessorData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME';

class org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionScriptProcessorData or org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptProcessorData;
        $jci_GenericProfileActionScriptProcessorData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionScriptProcessorData or org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData.jclinit; $jsf_GenericProfileActionScriptProcessorData__NAME }

    method initFields_GenericProfileActionScriptProcessorData() {
        self;
    }
    method jinit_GenericProfileActionScriptProcessorData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionScriptProcessorData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData', org::allbinary::input::automation::actions::script::condition::processors::GenericProfileActionScriptProcessorData);

