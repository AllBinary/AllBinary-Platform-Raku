# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileActionScriptConditionData;
my $jsf_GenericProfileActionScriptConditionData__NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME';

class org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActionScriptConditionData;
        $jci_GenericProfileActionScriptConditionData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData.jclinit; $jsf_GenericProfileActionScriptConditionData__NAME }

    method initFields_GenericProfileActionScriptConditionData() {
        self;
    }
    method jinit_GenericProfileActionScriptConditionData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileActionScriptConditionData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData', org::allbinary::input::automation::actions::script::condition::GenericProfileActionScriptConditionData);

