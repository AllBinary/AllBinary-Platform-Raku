# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationRobotUtil;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil is java::lang::Object {

    submethod TWEAK() { $jci_InputAutomationRobotUtil or org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotUtil;
        $jci_InputAutomationRobotUtil = True;
    }

    method initFields_InputAutomationRobotUtil() {
        self;
    }
    method jinit_InputAutomationRobotUtil_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotUtil();
        self;
    }
    method getChangeEvent_1($inputRobotInterface is copy) {
        $jci_InputAutomationRobotUtil or org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil.jclinit;
        my $inputAutomationRobotInterfaceWrapper = JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotInterfaceWrapper').new.jinit_InputAutomationRobotInterfaceWrapper_1($inputRobotInterface);
        my $inputAutomationRobotChangeEvent = JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent').new.jinit_InputAutomationRobotChangeEvent_1($inputAutomationRobotInterfaceWrapper);
        return $inputAutomationRobotChangeEvent;
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil', org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil);

