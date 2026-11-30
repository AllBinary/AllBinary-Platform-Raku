# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::ServiceFactory;
my $jci_InputAutomationModuleServiceFactory;

class org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory is java::lang::Object does org::osgi::framework::ServiceFactory {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputAutomationModuleInterfaceArray is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleServiceFactory or org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleServiceFactory;
        $jci_InputAutomationModuleServiceFactory = True;
    }

    method initFields_InputAutomationModuleServiceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationModuleServiceFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleServiceFactory();
        self;
    }
    method getService_2($bundle is copy, $registration is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getService');
        return JR.c('bundle::input::automation::module::InputAutomationModuleService').new.jinit_InputAutomationModuleService_1(self.getInputAutomationModuleInterfaceArray_0());
    }
    method ungetService_3($bundle is copy, $registration is copy, $service is copy) {
    }
    method getInputAutomationModuleInterfaceArray_0() {
        return $!jf_inputAutomationModuleInterfaceArray;
    }
    method setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray is copy) {
        $!jf_inputAutomationModuleInterfaceArray = $inputAutomationModuleInterfaceArray;
    }
}


JR.register('org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory', org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory);

