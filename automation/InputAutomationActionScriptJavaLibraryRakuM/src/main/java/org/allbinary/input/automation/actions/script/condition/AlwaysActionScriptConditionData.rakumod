# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
my $jci_AlwaysActionScriptConditionData;
my $jsf_AlwaysActionScriptConditionData__NAME = 'ALWAYS_ACTION_CONDITION_NAME';
my $jsf_AlwaysActionScriptConditionData__IS_ON = 'ALWAYS_ACTION_CONDITION_IS_ON';

class org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData is java::lang::Object {

    submethod TWEAK() { $jci_AlwaysActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData.jclinit; }

    method jclinit() {
        return if $jci_AlwaysActionScriptConditionData;
        $jci_AlwaysActionScriptConditionData = True;
    }
    method jsget_NAME() is rw { $jci_AlwaysActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData.jclinit; $jsf_AlwaysActionScriptConditionData__NAME }
    method jsget_IS_ON() is rw { $jci_AlwaysActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData.jclinit; $jsf_AlwaysActionScriptConditionData__IS_ON }

    method initFields_AlwaysActionScriptConditionData() {
        self;
    }
    method jinit_AlwaysActionScriptConditionData_0() {
        self.jinit_Object_0();
        self.initFields_AlwaysActionScriptConditionData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData);

