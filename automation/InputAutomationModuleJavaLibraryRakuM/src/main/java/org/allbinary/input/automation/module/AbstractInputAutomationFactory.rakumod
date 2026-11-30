# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface;
my $jci_AbstractInputAutomationFactory;

class org::allbinary::input::automation::module::AbstractInputAutomationFactory is org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface {
    has $.jf_name is rw = Any;
    has $.jf_jPanel is rw = Any;
    has $.jf_helpSet is rw = Any;

    submethod TWEAK() { $jci_AbstractInputAutomationFactory or org::allbinary::input::automation::module::AbstractInputAutomationFactory.jclinit; }

    method jclinit() {
        return if $jci_AbstractInputAutomationFactory;
        $jci_AbstractInputAutomationFactory = True;
        org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface.jclinit;
    }

    method initFields_AbstractInputAutomationFactory() {
        self;
    }
    method jinit_AbstractInputAutomationFactory_3($name is copy, $jPanel is copy, $helpSet is copy) {
        self.jinit_InputAutomationModuleFactoryInterface_0();
        self.initFields_AbstractInputAutomationFactory();
        $!jf_name = $name;
        $!jf_jPanel = $jPanel;
        $!jf_helpSet = $helpSet;
        self;
    }
    method jinit_AbstractInputAutomationFactory_2($name is copy, $jPanel is copy) {
        self.jinit_InputAutomationModuleFactoryInterface_0();
        self.initFields_AbstractInputAutomationFactory();
        $!jf_name = $name;
        $!jf_jPanel = $jPanel;
        my $url = JR.getClass(self).getResource_1('/help/Help.hs');
        $!jf_helpSet = JR.c('org::allbinary::logic::java::help::JavaHelpUtil').getInstance_0().getHelpSet_1($url);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getConfigurationJPanel_0() {
        return $!jf_jPanel;
    }
    method getHelpSet_0() {
        return $!jf_helpSet;
    }
}


JR.register('org::allbinary::input::automation::module::AbstractInputAutomationFactory', org::allbinary::input::automation::module::AbstractInputAutomationFactory);

