# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::BundleActivator;
my $jci_InputAutomationModuleBundleActivator;

class org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator is java::lang::Object does org::osgi::framework::BundleActivator {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputAutomationModuleInterface is rw = Any;
    has $.jf_serviceFactory is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleBundleActivator or org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleBundleActivator;
        $jci_InputAutomationModuleBundleActivator = True;
    }

    method initFields_InputAutomationModuleBundleActivator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationModuleBundleActivator_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleBundleActivator();
        self.init_0();
        self;
    }
    method init_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getInputAutomationConfigurationModuleChangeListener_1($context is copy) {
        my $serviceReference = $context.getServiceReference_1(JR.classOf('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener').getName_0());
        if ((($serviceReference).defined)) {
            my $inputAutomationConfigurationModuleChangeListener = $context.getService_1($serviceReference);
            if ((!($inputAutomationConfigurationModuleChangeListener).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Service For ServiceReference'));
            }
            return $inputAutomationConfigurationModuleChangeListener;
        } else {
            $!jf_logUtil.putF_3((JR.s('No ServiceReference: ') ~ JR.s(JR.classOf('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener').getName_0())), self, 'addModules');
            return Any;
        }
    }
    method addModules_1($context is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'addModules');
            my $inputAutomationConfigurationModuleChangeListener = self.getInputAutomationConfigurationModuleChangeListener_1($context);
            if ((($inputAutomationConfigurationModuleChangeListener).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < self.getInputAutomationModuleInterface_0().elems); JR.inc('INT', $index, 1)) {
                    my $inputAutomationConfigurationModuleChangeEvent = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil').getChangeEvent_1(self.getInputAutomationModuleInterface_0()[$index]);
                    $inputAutomationConfigurationModuleChangeListener.onAdd_1($inputAutomationConfigurationModuleChangeEvent);
                }
                }
            }
            CATCH { default {
                my $jcaughtN68788 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68788, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68788;
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, 'addModules');
                } else {
                    JR.throw($jcaughtN68788);
                }
            } }
        }
    }
    method registerAsService_1($bundleContext is copy) {
        JR.c('org::allbinary::osgi::OSGIActivatorUtil').registerAsService_3($bundleContext, self.getServiceFactory_0(), JR.classOf('bundle::input::automation::module::InputAutomationModuleServiceInterface').getName_0());
    }
    method removeModules_1($context is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'removeModules');
            my $inputAutomationConfigurationModuleChangeListener = self.getInputAutomationConfigurationModuleChangeListener_1($context);
            if ((($inputAutomationConfigurationModuleChangeListener).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < self.getInputAutomationModuleInterface_0().elems); JR.inc('INT', $index, 1)) {
                    my $inputAutomationConfigurationModuleChangeEvent = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationUtil').getChangeEvent_1(self.getInputAutomationModuleInterface_0()[$index]);
                    $inputAutomationConfigurationModuleChangeListener.onRemove_1($inputAutomationConfigurationModuleChangeEvent);
                }
                }
            }
            CATCH { default {
                my $jcaughtN69355 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69355, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69355;
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, 'removeModules');
                } else {
                    JR.throw($jcaughtN69355);
                }
            } }
        }
    }
    method start_1($context is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_START);
        self.addModules_1($context);
        self.registerAsService_1($context);
    }
    method stop_1($context is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'stop');
        self.removeModules_1($context);
    }
    method getInputAutomationModuleInterface_0() {
        return $!jf_inputAutomationModuleInterface;
    }
    method setInputAutomationModuleInterface_1($inputAutomationModuleInterface is copy) {
        $!jf_inputAutomationModuleInterface = $inputAutomationModuleInterface;
    }
    method getServiceFactory_0() {
        return $!jf_serviceFactory;
    }
    method setServiceFactory_1($serviceObject is copy) {
        $!jf_serviceFactory = $serviceObject;
    }
}


JR.register('org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator', org::allbinary::input::automation::module::osgi::InputAutomationModuleBundleActivator);

