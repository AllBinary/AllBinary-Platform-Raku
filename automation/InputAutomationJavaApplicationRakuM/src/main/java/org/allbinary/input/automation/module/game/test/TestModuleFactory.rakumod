# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::AbstractInputAutomationFactory;
my $jci_TestModuleFactory;
my $jsf_TestModuleFactory__NAME = Any;

class org::allbinary::input::automation::module::game::test::TestModuleFactory is org::allbinary::input::automation::module::AbstractInputAutomationFactory {
    has $.jf_blankModuleConfigurationJPanel is rw = Any;

    submethod TWEAK() { $jci_TestModuleFactory or org::allbinary::input::automation::module::game::test::TestModuleFactory.jclinit; }

    method jclinit() {
        return if $jci_TestModuleFactory;
        $jci_TestModuleFactory = True;
        org::allbinary::input::automation::module::AbstractInputAutomationFactory.jclinit;
        $jsf_TestModuleFactory__NAME = (JR.s('Test New Game') ~ JR.s(JR.c('org::allbinary::input::automation::module::InputAutomationModuleData').jsget_MODULE_NAME_END));
    }
    method jsget_NAME() is rw { $jci_TestModuleFactory or org::allbinary::input::automation::module::game::test::TestModuleFactory.jclinit; $jsf_TestModuleFactory__NAME }

    method initFields_TestModuleFactory() {
        self;
    }
    method jinit_TestModuleFactory_0() {
        self.jinit_AbstractInputAutomationFactory_2($jsf_TestModuleFactory__NAME, JR.c('org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel').new.jinit_BlankModuleConfigurationJPanel_0());
        self.initFields_TestModuleFactory();
        self;
    }
    method getName_0() {
        return $jsf_TestModuleFactory__NAME;
    }
    method getConfigurationJPanel_0() {
        return $!jf_blankModuleConfigurationJPanel;
    }
    method getInstance_0() {
        return Any;
    }
}


JR.register('org::allbinary::input::automation::module::game::test::TestModuleFactory', org::allbinary::input::automation::module::game::test::TestModuleFactory);

