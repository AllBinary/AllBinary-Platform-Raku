# Generated Code Do Not Modify
# package bundle.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
need bundle::input::automation::robot::InputAutomationRobotServiceInterface;
my $jci_InputAutomationRobotService;

class bundle::input::automation::robot::InputAutomationRobotService is java::lang::Object does bundle::input::automation::robot::InputAutomationRobotServiceInterface {
    has $.jf_inputRobotInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_InputAutomationRobotService or bundle::input::automation::robot::InputAutomationRobotService.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotService;
        $jci_InputAutomationRobotService = True;
    }

    method initFields_InputAutomationRobotService() {
        self;
    }
    method jinit_InputAutomationRobotService_1($inputRobotInterfaceArray is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotService();
        self.setInputRobotInterfaceArray_1($inputRobotInterfaceArray);
        self;
    }
    method getInputRobotInterfaceArray_0() {
        return $!jf_inputRobotInterfaceArray;
    }
    method setInputRobotInterfaceArray_1($inputRobotInterfaceArray is copy) {
        $!jf_inputRobotInterfaceArray = $inputRobotInterfaceArray;
    }
}


JR.register('bundle::input::automation::robot::InputAutomationRobotService', bundle::input::automation::robot::InputAutomationRobotService);

