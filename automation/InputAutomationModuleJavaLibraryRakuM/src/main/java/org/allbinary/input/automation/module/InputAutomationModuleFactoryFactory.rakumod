# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModuleFactoryFactory;

class org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_defaultListModelHelper is rw = Any;
    has $.jf_helpSetListenerInterface is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleFactoryFactory or org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleFactoryFactory;
        $jci_InputAutomationModuleFactoryFactory = True;
    }

    method initFields_InputAutomationModuleFactoryFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InputAutomationModuleFactoryFactory_2($inputAutomationModuleConfigurations is copy, $helpSetListenerInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleFactoryFactory();
        $!jf_helpSetListenerInterface = $helpSetListenerInterface;
        $!jf_defaultListModelHelper = JR.c('org::allbinary::input::automation::module::DefaultListModelHelper').new.jinit_DefaultListModelHelper_0();
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $collection = $inputAutomationModuleConfigurations.getHashMap_0().values_0();
        my $iterator = $collection.iterator_0();
        my $inputAutomationModuleConfiguration = Any;
        while ($iterator.hasNext_0()) {
            $inputAutomationModuleConfiguration = $iterator.next_0();
            self.add_1($inputAutomationModuleConfiguration);
        }
        $!jf_defaultListModelHelper.initDefaultModelList_0();
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s('Loaded ') ~ JR.str($!jf_hashMap.size_0()))) ~ JR.s('/'))) ~ JR.str($!jf_defaultListModelHelper.getListModel_0().getSize_0()))) ~ JR.s(' Input Automation Modules')), self, 'Contructor');
        self;
    }
    method add_1($inputAutomationModuleConfiguration is copy) {
        my $inputAutomationModuleInterface = $inputAutomationModuleConfiguration.getInputAutomationModuleInterface_0();
        $!jf_hashMap.put_2($inputAutomationModuleConfiguration.getName_0(), $inputAutomationModuleInterface);
        $!jf_defaultListModelHelper.add_1($inputAutomationModuleConfiguration.getName_0());
        my $helpSet = $inputAutomationModuleInterface.getHelpSet_0();
        if ((!JR.c('org::allbinary::logic::java::help::JavaHelpSetNotifier').isNotified_1($helpSet))) {
            my $helpSetEvent = JR.c('javax::help::event::HelpSetEvent').new.jinit_HelpSetEvent_3(self, $helpSet, JR.c('javax::help::event::HelpSetEvent').jsget_HELPSET_ADDED);
            $!jf_helpSetListenerInterface.helpSetAdded_1($helpSetEvent);
        }
    }
    method getListModel_0() {
        return $!jf_defaultListModelHelper.getListModel_0();
    }
    method getInstance_1($moduleName is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3((JR.s('Getting Module: ') ~ JR.s($moduleName)), self, $commonStrings.jf_GET_INSTANCE);
        my $inputAutomationModuleFactoryInterface = $!jf_hashMap.get_1($moduleName);
        if ((!($inputAutomationModuleFactoryInterface).defined)) {
            $!jf_logUtil.putF_3((JR.s((JR.s('Module: ') ~ JR.s($moduleName))) ~ JR.s(' was null')), self, $commonStrings.jf_GET_INSTANCE);
        }
        return $inputAutomationModuleFactoryInterface;
    }
}


JR.register('org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory', org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory);

