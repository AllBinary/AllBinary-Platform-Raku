# Generated Code Do Not Modify
# package bundle.input.automation.module.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationConfigurationModuleChangeListener;

role bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener {
}

class bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationConfigurationModuleChangeListener;
        $jci_InputAutomationConfigurationModuleChangeListener = True;
    }
    
    
}


JR.register('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener', bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener);
JR.register('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener_jstatics', bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener_jstatics);
#jdeclare: onAdd_1 onRemove_1

