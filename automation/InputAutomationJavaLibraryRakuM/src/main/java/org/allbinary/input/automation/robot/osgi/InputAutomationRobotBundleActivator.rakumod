# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::BundleActivator;
my $jci_InputAutomationRobotBundleActivator;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotBundleActivator is java::lang::Object does org::osgi::framework::BundleActivator {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputRobotInterface is rw = Any;
    has $.jf_serviceFactory is rw = Any;

    submethod TWEAK() { $jci_InputAutomationRobotBundleActivator or org::allbinary::input::automation::robot::osgi::InputAutomationRobotBundleActivator.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotBundleActivator;
        $jci_InputAutomationRobotBundleActivator = True;
    }

    method initFields_InputAutomationRobotBundleActivator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationRobotBundleActivator_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationRobotBundleActivator();
        self.init_0();
        self;
    }
    method init_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method registerAsService_1($bundleContext is copy) {
        JR.c('org::allbinary::osgi::OSGIActivatorUtil').registerAsService_3($bundleContext, self.getServiceFactory_0(), JR.classOf('bundle::input::automation::robot::InputAutomationRobotServiceInterface').getName_0());
    }
    method getInputAutomationRobotChangeListener_1($context is copy) {
        my $serviceReference = $context.getServiceReference_1(JR.classOf('bundle::input::automation::robot::InputAutomationRobotChangeListener').getName_0());
        if ((($serviceReference).defined)) {
            my $inputAutomationRobotChangeListener = $context.getService_1($serviceReference);
            if ((!($inputAutomationRobotChangeListener).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Service For ServiceReference'));
            }
            return $inputAutomationRobotChangeListener;
        } else {
            $!jf_logUtil.putF_3((JR.s('No ServiceReference: ') ~ JR.s(JR.classOf('bundle::input::automation::robot::InputAutomationRobotChangeListener').getName_0())), self, 'getInputAutomationRobotChangeListener');
            return Any;
        }
    }
    method addRobots_1($context is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'addRobots');
            my $inputAutomationRobotChangeListener = self.getInputAutomationRobotChangeListener_1($context);
            if ((($inputAutomationRobotChangeListener).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < self.getInputRobotInterface_0().elems); JR.inc('INT', $index, 1)) {
                    my $inputAutomationRobotChangeEvent = JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil').getChangeEvent_1(self.getInputRobotInterface_0()[$index]);
                    $inputAutomationRobotChangeListener.onAdd_1($inputAutomationRobotChangeEvent);
                }
                }
            }
            CATCH { default {
                my $jcaughtN69284 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69284, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69284;
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, 'addModules');
                } else {
                    JR.throw($jcaughtN69284);
                }
            } }
        }
    }
    method removeRobots_1($context is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'removeRobots');
            my $inputAutomationRobotChangeListener = self.getInputAutomationRobotChangeListener_1($context);
            if ((($inputAutomationRobotChangeListener).defined)) {
                {
                    my $index = 0;
                    loop (; ($index < self.getInputRobotInterface_0().elems); JR.inc('INT', $index, 1)) {
                    my $inputAutomationRobotChangeEvent = JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotUtil').getChangeEvent_1(self.getInputRobotInterface_0()[$index]);
                    $inputAutomationRobotChangeListener.onRemove_1($inputAutomationRobotChangeEvent);
                }
                }
            }
            CATCH { default {
                my $jcaughtN69736 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69736, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69736;
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, 'removeRobots');
                } else {
                    JR.throw($jcaughtN69736);
                }
            } }
        }
    }
    method start_1($context is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_START);
        self.addRobots_1($context);
        self.registerAsService_1($context);
    }
    method stop_1($context is copy) {
        $!jf_logUtil.putF_3('Stop', self, $!jf_commonStrings.jf_START);
        self.removeRobots_1($context);
    }
    method getServiceFactory_0() {
        return $!jf_serviceFactory;
    }
    method setServiceFactory_1($serviceObject is copy) {
        $!jf_serviceFactory = $serviceObject;
    }
    method getInputRobotInterface_0() {
        return $!jf_inputRobotInterface;
    }
    method setInputRobotInterface_1($inputRobotInterface is copy) {
        $!jf_inputRobotInterface = $inputRobotInterface;
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotBundleActivator', org::allbinary::input::automation::robot::osgi::InputAutomationRobotBundleActivator);

