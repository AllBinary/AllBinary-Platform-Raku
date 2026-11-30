# Generated Code Do Not Modify
# package bundle.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator;
my $jci_InputAutomationGenericModuleBundleActivator;

class bundle::input::automation::module::generic::InputAutomationGenericModuleBundleActivator is org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator {

    submethod TWEAK() { $jci_InputAutomationGenericModuleBundleActivator or bundle::input::automation::module::generic::InputAutomationGenericModuleBundleActivator.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationGenericModuleBundleActivator;
        $jci_InputAutomationGenericModuleBundleActivator = True;
        org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator.jclinit;
    }

    method initFields_InputAutomationGenericModuleBundleActivator() {
        self;
    }
    method jinit_InputAutomationGenericModuleBundleActivator_0() {
        self.jinit_InputAutomationModuleBundleActivator_0();
        self.initFields_InputAutomationGenericModuleBundleActivator();
        self;
    }
    method init_0() {
        my $inputAutomationGenericModuleServiceFactory = JR.c('org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory').getInstance_0();
        self.setInputAutomationModuleInterface_1($inputAutomationGenericModuleServiceFactory.getInputAutomationModuleInterfaceArray_0());
        self.setServiceFactory_1($inputAutomationGenericModuleServiceFactory);
    }
}


JR.register('bundle::input::automation::module::generic::InputAutomationGenericModuleBundleActivator', bundle::input::automation::module::generic::InputAutomationGenericModuleBundleActivator);

