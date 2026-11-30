# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::AbstractInputAutomationFactory;
my $jci_GenericModuleFactory;
my $jsf_GenericModuleFactory__NAME = Any;

class org::allbinary::input::automation::module::generic::GenericModuleFactory is org::allbinary::input::automation::module::AbstractInputAutomationFactory {

    submethod TWEAK() { $jci_GenericModuleFactory or org::allbinary::input::automation::module::generic::GenericModuleFactory.jclinit; }

    method jclinit() {
        return if $jci_GenericModuleFactory;
        $jci_GenericModuleFactory = True;
        org::allbinary::input::automation::module::AbstractInputAutomationFactory.jclinit;
        $jsf_GenericModuleFactory__NAME = (JR.s('Generic') ~ JR.s(JR.c('org::allbinary::input::automation::module::InputAutomationModuleData').jsget_MODULE_NAME_END));
    }
    method jsget_NAME() is rw { $jci_GenericModuleFactory or org::allbinary::input::automation::module::generic::GenericModuleFactory.jclinit; $jsf_GenericModuleFactory__NAME }

    method initFields_GenericModuleFactory() {
        self;
    }
    method jinit_GenericModuleFactory_0() {
        self.jinit_AbstractInputAutomationFactory_2($jsf_GenericModuleFactory__NAME, JR.c('org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel').new.jinit_GenericModuleConfigurationJPanel_0());
        self.initFields_GenericModuleFactory();
        self;
    }
    method getInstance_0() {
        my $genericProfile = (self.getConfigurationJPanel_0()).getSelectedGenericProfile_0();
        my $inputAutomationActionInterface = JR.c('org::allbinary::input::automation::module::generic::GenericInputAutomationAction').new.jinit_GenericInputAutomationAction_0();
        return JR.c('org::allbinary::input::automation::module::generic::GenericInputAutomationWorker').new.jinit_GenericInputAutomationWorker_4($inputAutomationActionInterface, $genericProfile, JR.c('org::allbinary::input::automation::module::generic::constraints::NoMotionRectangleConstraints').new.jinit_NoMotionRectangleConstraints_0(), JR.c('org::allbinary::input::automation::module::generic::constraints::NoImageComparatorConstraints').new.jinit_NoImageComparatorConstraints_0());
    }
}


JR.register('org::allbinary::input::automation::module::generic::GenericModuleFactory', org::allbinary::input::automation::module::generic::GenericModuleFactory);

