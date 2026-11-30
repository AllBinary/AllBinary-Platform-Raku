# Generated Code Do Not Modify
# package bundle.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need bundle::input::automation::module::InputAutomationModuleServiceInterface;
my $jci_InputAutomationModuleService;

class bundle::input::automation::module::InputAutomationModuleService is java::lang::Object does bundle::input::automation::module::InputAutomationModuleServiceInterface {
    has $.jf_inputAutomationModuleInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleService or bundle::input::automation::module::InputAutomationModuleService.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleService;
        $jci_InputAutomationModuleService = True;
    }

    method initFields_InputAutomationModuleService() {
        self;
    }
    method jinit_InputAutomationModuleService_1($inputAutomationModuleInterfaceArray is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleService();
        self.setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray);
        self;
    }
    method getInputAutomationModuleInterfaceArray_0() {
        return $!jf_inputAutomationModuleInterfaceArray;
    }
    method setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray is copy) {
        $!jf_inputAutomationModuleInterfaceArray = $inputAutomationModuleInterfaceArray;
    }
}


JR.register('bundle::input::automation::module::InputAutomationModuleService', bundle::input::automation::module::InputAutomationModuleService);

