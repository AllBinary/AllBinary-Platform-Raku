# Generated Code Do Not Modify
# package bundle.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::OSGIServiceInterface;
my $jci_InputAutomationRobotServiceInterface;

role bundle::input::automation::robot::InputAutomationRobotServiceInterface does org::allbinary::osgi::OSGIServiceInterface {
}

class bundle::input::automation::robot::InputAutomationRobotServiceInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationRobotServiceInterface;
        $jci_InputAutomationRobotServiceInterface = True;
    }
    
}


JR.register('bundle::input::automation::robot::InputAutomationRobotServiceInterface', bundle::input::automation::robot::InputAutomationRobotServiceInterface);
JR.register('bundle::input::automation::robot::InputAutomationRobotServiceInterface_jstatics', bundle::input::automation::robot::InputAutomationRobotServiceInterface_jstatics);
#jdeclare: getInputRobotInterfaceArray_0

