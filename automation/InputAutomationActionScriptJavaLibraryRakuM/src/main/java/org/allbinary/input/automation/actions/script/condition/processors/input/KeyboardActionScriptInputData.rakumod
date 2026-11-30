# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyboardActionScriptInputData;
my $jsf_KeyboardActionScriptInputData__NAME = 'KEY_ACTION_INPUT_NAME';
my $jsf_KeyboardActionScriptInputData__KEY = 'KEY_ACTION_INPUT_KEY';
my $jsf_KeyboardActionScriptInputData__DELAY_BETWEEN_KEYS = 'KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS';
my $jsf_KeyboardActionScriptInputData__PRESS = 'KEY_ACTION_INPUT_PRESS';
my $jsf_KeyboardActionScriptInputData__RELEASE = 'KEY_ACTION_INPUT_RELEASE';

class org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData is java::lang::Object {

    submethod TWEAK() { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; }

    method jclinit() {
        return if $jci_KeyboardActionScriptInputData;
        $jci_KeyboardActionScriptInputData = True;
    }
    method jsget_NAME() is rw { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; $jsf_KeyboardActionScriptInputData__NAME }
    method jsget_KEY() is rw { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; $jsf_KeyboardActionScriptInputData__KEY }
    method jsget_DELAY_BETWEEN_KEYS() is rw { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; $jsf_KeyboardActionScriptInputData__DELAY_BETWEEN_KEYS }
    method jsget_PRESS() is rw { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; $jsf_KeyboardActionScriptInputData__PRESS }
    method jsget_RELEASE() is rw { $jci_KeyboardActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData.jclinit; $jsf_KeyboardActionScriptInputData__RELEASE }

    method initFields_KeyboardActionScriptInputData() {
        self;
    }
    method jinit_KeyboardActionScriptInputData_0() {
        self.jinit_Object_0();
        self.initFields_KeyboardActionScriptInputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData);

