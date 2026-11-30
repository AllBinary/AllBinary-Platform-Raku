# Generated Code Do Not Modify
# package bundle.input.automation.robot
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationRobotChangeListener;

role bundle::input::automation::robot::InputAutomationRobotChangeListener {
}

class bundle::input::automation::robot::InputAutomationRobotChangeListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationRobotChangeListener;
        $jci_InputAutomationRobotChangeListener = True;
    }
    
    
}


JR.register('bundle::input::automation::robot::InputAutomationRobotChangeListener', bundle::input::automation::robot::InputAutomationRobotChangeListener);
JR.register('bundle::input::automation::robot::InputAutomationRobotChangeListener_jstatics', bundle::input::automation::robot::InputAutomationRobotChangeListener_jstatics);
#jdeclare: onAdd_1 onRemove_1

