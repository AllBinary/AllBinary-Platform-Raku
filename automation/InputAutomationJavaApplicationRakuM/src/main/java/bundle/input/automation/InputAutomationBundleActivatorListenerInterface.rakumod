# Generated Code Do Not Modify
# package bundle.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationBundleActivatorListenerInterface;

role bundle::input::automation::InputAutomationBundleActivatorListenerInterface {
}

class bundle::input::automation::InputAutomationBundleActivatorListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationBundleActivatorListenerInterface;
        $jci_InputAutomationBundleActivatorListenerInterface = True;
    }
    
    
}


JR.register('bundle::input::automation::InputAutomationBundleActivatorListenerInterface', bundle::input::automation::InputAutomationBundleActivatorListenerInterface);
JR.register('bundle::input::automation::InputAutomationBundleActivatorListenerInterface_jstatics', bundle::input::automation::InputAutomationBundleActivatorListenerInterface_jstatics);
#jdeclare: registerAsService_0 useServices_0

