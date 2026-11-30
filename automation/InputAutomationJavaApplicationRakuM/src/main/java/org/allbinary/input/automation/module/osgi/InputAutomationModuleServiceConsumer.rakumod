# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::service::InputAutomationServiceConsumer;
my $jci_InputAutomationModuleServiceConsumer;

class org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer is org::allbinary::osgi::service::InputAutomationServiceConsumer {

    submethod TWEAK() { $jci_InputAutomationModuleServiceConsumer or org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleServiceConsumer;
        $jci_InputAutomationModuleServiceConsumer = True;
        org::allbinary::osgi::service::InputAutomationServiceConsumer.jclinit;
    }

    method initFields_InputAutomationModuleServiceConsumer() {
        self;
    }
    method jinit_InputAutomationModuleServiceConsumer_1($bundleContext is copy) {
        self.jinit_InputAutomationServiceConsumer_3(JR.classOf('bundle::input::automation::module::InputAutomationModuleServiceInterface').getName_0(), $bundleContext, JR.c('org::allbinary::input::automation::module::osgi::InputAutomationModuleOSGIServiceVisitor').new.jinit_InputAutomationModuleOSGIServiceVisitor_0());
        self.initFields_InputAutomationModuleServiceConsumer();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer', org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer);

