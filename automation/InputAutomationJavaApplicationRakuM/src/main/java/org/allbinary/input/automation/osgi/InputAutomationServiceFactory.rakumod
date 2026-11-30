# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::ServiceFactory;
my $jci_InputAutomationServiceFactory;
my $jsf_InputAutomationServiceFactory__inputAutomationServiceFactory = Any;

class org::allbinary::input::automation::osgi::InputAutomationServiceFactory is java::lang::Object does org::osgi::framework::ServiceFactory {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_InputAutomationServiceFactory or org::allbinary::input::automation::osgi::InputAutomationServiceFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationServiceFactory;
        $jci_InputAutomationServiceFactory = True;
        $jsf_InputAutomationServiceFactory__inputAutomationServiceFactory = JR.c('org::allbinary::input::automation::osgi::InputAutomationServiceFactory').new.jinit_InputAutomationServiceFactory_0();
    }
    method jsget_inputAutomationServiceFactory() is rw { $jci_InputAutomationServiceFactory or org::allbinary::input::automation::osgi::InputAutomationServiceFactory.jclinit; $jsf_InputAutomationServiceFactory__inputAutomationServiceFactory }

    method initFields_InputAutomationServiceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationServiceFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationServiceFactory();
        self;
    }
    method getInstance_0() {
        $jci_InputAutomationServiceFactory or org::allbinary::input::automation::osgi::InputAutomationServiceFactory.jclinit;
        return $jsf_InputAutomationServiceFactory__inputAutomationServiceFactory;
    }
    method getService_2($bundle is copy, $registration is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getService');
        return JR.c('org::allbinary::input::automation::InputAutomationJFrame').getInstance_0();
    }
    method ungetService_3($bundle is copy, $registration is copy, $service is copy) {
    }
}


JR.register('org::allbinary::input::automation::osgi::InputAutomationServiceFactory', org::allbinary::input::automation::osgi::InputAutomationServiceFactory);

