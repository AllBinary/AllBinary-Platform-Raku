# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorAtActionScriptConditionData;
my $jsf_ColorAtActionScriptConditionData__NAME = 'COLOR_AT_ACTION_CONDITION_NAME';
my $jsf_ColorAtActionScriptConditionData__LOCATION_X = 'COLOR_AT_ACTION_CONDITION_LOCATION_X';
my $jsf_ColorAtActionScriptConditionData__LOCATION_Y = 'COLOR_AT_ACTION_CONDITION_LOCATION_Y';
my $jsf_ColorAtActionScriptConditionData__MIN_RED = 'COLOR_AT_ACTION_CONDITION_MIN_RED';
my $jsf_ColorAtActionScriptConditionData__MAX_RED = 'COLOR_AT_ACTION_CONDITION_MAX_RED';
my $jsf_ColorAtActionScriptConditionData__MIN_GREEN = 'COLOR_AT_ACTION_CONDITION_MIN_GREEN';
my $jsf_ColorAtActionScriptConditionData__MAX_GREEN = 'COLOR_AT_ACTION_CONDITION_MAX_GREEN';
my $jsf_ColorAtActionScriptConditionData__MIN_BLUE = 'COLOR_AT_ACTION_CONDITION_MIN_BLUE';
my $jsf_ColorAtActionScriptConditionData__MAX_BLUE = 'COLOR_AT_ACTION_CONDITION_MAX_BLUE';

class org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData is java::lang::Object {

    submethod TWEAK() { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; }

    method jclinit() {
        return if $jci_ColorAtActionScriptConditionData;
        $jci_ColorAtActionScriptConditionData = True;
    }
    method jsget_NAME() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__NAME }
    method jsget_LOCATION_X() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__LOCATION_X }
    method jsget_LOCATION_Y() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__LOCATION_Y }
    method jsget_MIN_RED() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MIN_RED }
    method jsget_MAX_RED() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MAX_RED }
    method jsget_MIN_GREEN() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MIN_GREEN }
    method jsget_MAX_GREEN() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MAX_GREEN }
    method jsget_MIN_BLUE() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MIN_BLUE }
    method jsget_MAX_BLUE() is rw { $jci_ColorAtActionScriptConditionData or org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData.jclinit; $jsf_ColorAtActionScriptConditionData__MAX_BLUE }

    method initFields_ColorAtActionScriptConditionData() {
        self;
    }
    method jinit_ColorAtActionScriptConditionData_0() {
        self.jinit_Object_0();
        self.initFields_ColorAtActionScriptConditionData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData', org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionData);

