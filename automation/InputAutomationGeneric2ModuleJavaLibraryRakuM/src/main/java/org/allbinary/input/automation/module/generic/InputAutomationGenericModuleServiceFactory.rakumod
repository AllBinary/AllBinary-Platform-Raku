# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory;
my $jci_InputAutomationGenericModuleServiceFactory;
my $jsf_InputAutomationGenericModuleServiceFactory__inputAutomationGenericModuleServiceFactory = Any;

class org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory is org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InputAutomationGenericModuleServiceFactory or org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationGenericModuleServiceFactory;
        $jci_InputAutomationGenericModuleServiceFactory = True;
        org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceFactory.jclinit;
        $jsf_InputAutomationGenericModuleServiceFactory__inputAutomationGenericModuleServiceFactory = JR.c('org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory').new.jinit_InputAutomationGenericModuleServiceFactory_0();
    }
    method jsget_inputAutomationGenericModuleServiceFactory() is rw { $jci_InputAutomationGenericModuleServiceFactory or org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory.jclinit; $jsf_InputAutomationGenericModuleServiceFactory__inputAutomationGenericModuleServiceFactory }

    method initFields_InputAutomationGenericModuleServiceFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InputAutomationGenericModuleServiceFactory_0() {
        self.jinit_InputAutomationModuleServiceFactory_0();
        self.initFields_InputAutomationGenericModuleServiceFactory();
        {
            my $inputAutomationModuleInterfaceArray = JR.newArray(1, Any);
            $inputAutomationModuleInterfaceArray[0] = JR.c('org::allbinary::input::automation::module::generic::GenericModuleFactory').new.jinit_GenericModuleFactory_0();
            self.setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray);
            CATCH { default {
                my $jcaughtN67648 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67648, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67648;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN67648);
                }
            } }
        }
        self;
    }
    method getInstance_0() {
        $jci_InputAutomationGenericModuleServiceFactory or org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory.jclinit;
        return $jsf_InputAutomationGenericModuleServiceFactory__inputAutomationGenericModuleServiceFactory;
    }
}


JR.register('org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory', org::allbinary::input::automation::module::generic::InputAutomationGenericModuleServiceFactory);

