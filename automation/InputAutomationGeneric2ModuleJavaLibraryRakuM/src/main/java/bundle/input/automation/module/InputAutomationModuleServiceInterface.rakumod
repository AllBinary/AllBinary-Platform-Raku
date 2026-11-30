# Generated Code Do Not Modify
# package bundle.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::OSGIServiceInterface;
my $jci_InputAutomationModuleServiceInterface;

role bundle::input::automation::module::InputAutomationModuleServiceInterface does org::allbinary::osgi::OSGIServiceInterface {
}

class bundle::input::automation::module::InputAutomationModuleServiceInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_InputAutomationModuleServiceInterface;
        $jci_InputAutomationModuleServiceInterface = True;
    }
    
}


JR.register('bundle::input::automation::module::InputAutomationModuleServiceInterface', bundle::input::automation::module::InputAutomationModuleServiceInterface);
JR.register('bundle::input::automation::module::InputAutomationModuleServiceInterface_jstatics', bundle::input::automation::module::InputAutomationModuleServiceInterface_jstatics);
#jdeclare: getInputAutomationModuleInterfaceArray_0

