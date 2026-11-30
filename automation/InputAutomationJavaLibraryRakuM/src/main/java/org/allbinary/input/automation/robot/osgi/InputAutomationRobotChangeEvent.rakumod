# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationRobotChangeEvent;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent is java::lang::Object {
    has $.jf_inputAutomationRobotInterfaceWrapper is rw = Any;

    submethod TWEAK() { $jci_InputAutomationRobotChangeEvent or org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotChangeEvent;
        $jci_InputAutomationRobotChangeEvent = True;
    }

    method initFields_InputAutomationRobotChangeEvent() {
        self;
    }
    method jinit_InputAutomationRobotChangeEvent_1($inputAutomationRobotInterfaceWrapper is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotChangeEvent();
        self.setInputAutomationRobotInterfaceWrapper_1($inputAutomationRobotInterfaceWrapper);
        self;
    }
    method getInputAutomationRobotInterfaceWrapper_0() {
        return $!jf_inputAutomationRobotInterfaceWrapper;
    }
    method setInputAutomationRobotInterfaceWrapper_1($inputAutomationRobotInterfaceWrapper is copy) {
        $!jf_inputAutomationRobotInterfaceWrapper = $inputAutomationRobotInterfaceWrapper;
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent', org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent);

