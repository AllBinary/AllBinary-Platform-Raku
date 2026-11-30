# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_MouseActionScriptInputData;
my $jsf_MouseActionScriptInputData__NAME = 'MOUSE_ACTION_INPUT_NAME';
my $jsf_MouseActionScriptInputData__BUTTONS = 'MOUSE_ACTION_INPUT_BUTTONS';
my $jsf_MouseActionScriptInputData__MOVE = 'MOUSE_ACTION_INPUT_MOVE';
my $jsf_MouseActionScriptInputData__MOVE_X = 'MOUSE_ACTION_INPUT_MOVE_X';
my $jsf_MouseActionScriptInputData__MOVE_Y = 'MOUSE_ACTION_INPUT_MOVE_Y';

class org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData is java::lang::Object {

    submethod TWEAK() { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; }

    method jclinit() {
        return if $jci_MouseActionScriptInputData;
        $jci_MouseActionScriptInputData = True;
    }
    method jsget_NAME() is rw { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; $jsf_MouseActionScriptInputData__NAME }
    method jsget_BUTTONS() is rw { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; $jsf_MouseActionScriptInputData__BUTTONS }
    method jsget_MOVE() is rw { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; $jsf_MouseActionScriptInputData__MOVE }
    method jsget_MOVE_X() is rw { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; $jsf_MouseActionScriptInputData__MOVE_X }
    method jsget_MOVE_Y() is rw { $jci_MouseActionScriptInputData or org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData.jclinit; $jsf_MouseActionScriptInputData__MOVE_Y }

    method initFields_MouseActionScriptInputData() {
        self;
    }
    method jinit_MouseActionScriptInputData_0() {
        self.jinit_Object_0();
        self.initFields_MouseActionScriptInputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData);

