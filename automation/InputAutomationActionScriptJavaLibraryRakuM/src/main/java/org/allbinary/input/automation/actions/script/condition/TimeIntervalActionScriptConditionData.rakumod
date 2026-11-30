# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeIntervalActionScriptConditionData;
my $jsf_TimeIntervalActionScriptConditionData__NAME = 'TIME_INTERVAL_ACTION_CONDITION_NAME';
my $jsf_TimeIntervalActionScriptConditionData__TIME = 'TIME_INTERVAL_ACTION_CONDITION_TIME';

class org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData is java::lang::Object {

    submethod TWEAK() { $jci_TimeIntervalActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData.jclinit; }

    method jclinit() {
        return if $jci_TimeIntervalActionScriptConditionData;
        $jci_TimeIntervalActionScriptConditionData = True;
    }
    method jsget_NAME() is rw { $jci_TimeIntervalActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData.jclinit; $jsf_TimeIntervalActionScriptConditionData__NAME }
    method jsget_TIME() is rw { $jci_TimeIntervalActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData.jclinit; $jsf_TimeIntervalActionScriptConditionData__TIME }

    method initFields_TimeIntervalActionScriptConditionData() {
        self;
    }
    method jinit_TimeIntervalActionScriptConditionData_0() {
        self.jinit_Object_0();
        self.initFields_TimeIntervalActionScriptConditionData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData);

