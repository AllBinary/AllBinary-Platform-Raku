# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationRobotInterfaceWrapper;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotInterfaceWrapper is java::lang::Object {
    has $.jf_inputRobotInterface is rw = Any;

    submethod TWEAK() { $jci_InputAutomationRobotInterfaceWrapper or org::allbinary::input::automation::robot::osgi::InputAutomationRobotInterfaceWrapper.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotInterfaceWrapper;
        $jci_InputAutomationRobotInterfaceWrapper = True;
    }

    method initFields_InputAutomationRobotInterfaceWrapper() {
        self;
    }
    method jinit_InputAutomationRobotInterfaceWrapper_1($inputRobotInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotInterfaceWrapper();
        self.setInputRobotInterface_1($inputRobotInterface);
        self;
    }
    method getInputRobotInterface_0() {
        return $!jf_inputRobotInterface;
    }
    method setInputRobotInterface_1($inputRobotInterface is copy) {
        $!jf_inputRobotInterface = $inputRobotInterface;
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotInterfaceWrapper', org::allbinary::input::automation::robot::osgi::InputAutomationRobotInterfaceWrapper);

