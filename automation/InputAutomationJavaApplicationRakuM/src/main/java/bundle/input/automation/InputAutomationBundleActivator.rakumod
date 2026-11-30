# Generated Code Do Not Modify
# package bundle.input.automation
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::BundleActivator;
need bundle::input::automation::InputAutomationBundleActivatorListenerInterface;
my $jci_InputAutomationBundleActivator;
my $jsf_InputAutomationBundleActivator__moduleManagementThread = Any;
my $jsf_InputAutomationBundleActivator__bundleContext = Any;

class bundle::input::automation::InputAutomationBundleActivator is java::lang::Object does org::osgi::framework::BundleActivator does bundle::input::automation::InputAutomationBundleActivatorListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_InputAutomationBundleActivator or bundle::input::automation::InputAutomationBundleActivator.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationBundleActivator;
        $jci_InputAutomationBundleActivator = True;
    }
    method jsget_moduleManagementThread() is rw { $jci_InputAutomationBundleActivator or bundle::input::automation::InputAutomationBundleActivator.jclinit; $jsf_InputAutomationBundleActivator__moduleManagementThread }
    method jsget_bundleContext() is rw { $jci_InputAutomationBundleActivator or bundle::input::automation::InputAutomationBundleActivator.jclinit; $jsf_InputAutomationBundleActivator__bundleContext }

    method initFields_InputAutomationBundleActivator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_InputAutomationBundleActivator_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationBundleActivator();
        self;
    }
    method getBundleContext_0() {
        $jci_InputAutomationBundleActivator or bundle::input::automation::InputAutomationBundleActivator.jclinit;
        return $jsf_InputAutomationBundleActivator__bundleContext;
    }
    method start_1($bundleContext is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_START);
            $jsf_InputAutomationBundleActivator__bundleContext = $bundleContext;
            $jsf_InputAutomationBundleActivator__moduleManagementThread = JR.c('java::lang::Thread').new.jinit_Thread_1(JR.c('org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable').new.jinit_InputAutomationNewBundleRunnable_1(self));
            $jsf_InputAutomationBundleActivator__moduleManagementThread.start_0();
            JR.c('org::allbinary::input::automation::InputAutomationJFrame').create_1(self);
            CATCH { default {
                my $jcaughtN70732 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70732, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70732;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_START, $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70732);
                }
            } }
        }
    }
    method registerAsService_0() {
        JR.c('org::allbinary::osgi::OSGIActivatorUtil').registerAsService_3(self.getBundleContext_0(), JR.c('org::allbinary::input::automation::osgi::InputAutomationServiceFactory').getInstance_0(), JR.classOf('bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener').getName_0());
        JR.c('org::allbinary::osgi::OSGIActivatorUtil').registerAsService_3(self.getBundleContext_0(), JR.c('org::allbinary::input::automation::osgi::InputAutomationServiceFactory').getInstance_0(), JR.classOf('bundle::input::automation::robot::InputAutomationRobotChangeListener').getName_0());
    }
    method useServices_0() {
        JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer').new.jinit_InputAutomationRobotServiceConsumer_1(self.getBundleContext_0()).process_0();
        JR.c('org::allbinary::input::automation::module::osgi::InputAutomationModuleServiceConsumer').new.jinit_InputAutomationModuleServiceConsumer_1(self.getBundleContext_0()).process_0();
    }
    method stop_1($context is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'stop');
        if (((JR.c('org::allbinary::input::automation::InputAutomationJFrame').getInstance_0()).defined)) {
            JR.c('org::allbinary::input::automation::InputAutomationJFrame').destroy_0();
        } else {
            $!jf_logUtil.putF_3('Nothing to stop', self, 'stop');
        }
    }
}


JR.register('bundle::input::automation::InputAutomationBundleActivator', bundle::input::automation::InputAutomationBundleActivator);

