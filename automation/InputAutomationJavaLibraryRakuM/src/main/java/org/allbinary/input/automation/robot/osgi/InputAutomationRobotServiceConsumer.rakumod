# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::osgi::service::InputAutomationServiceConsumer;
my $jci_InputAutomationRobotServiceConsumer;

class org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer is org::allbinary::osgi::service::InputAutomationServiceConsumer {

    submethod TWEAK() { $jci_InputAutomationRobotServiceConsumer or org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationRobotServiceConsumer;
        $jci_InputAutomationRobotServiceConsumer = True;
        org::allbinary::osgi::service::InputAutomationServiceConsumer.jclinit;
    }

    method initFields_InputAutomationRobotServiceConsumer() {
        self;
    }
    method jinit_InputAutomationRobotServiceConsumer_1($bundleContext is copy) {
        self.jinit_InputAutomationServiceConsumer_3(JR.classOf('bundle::input::automation::robot::InputAutomationRobotServiceInterface').getName_0(), $bundleContext, JR.c('org::allbinary::input::automation::robot::osgi::InputAutomationRobotOSGIServiceVisitor').new.jinit_InputAutomationRobotOSGIServiceVisitor_0());
        self.initFields_InputAutomationRobotServiceConsumer();
        self;
    }
}


JR.register('org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer', org::allbinary::input::automation::robot::osgi::InputAutomationRobotServiceConsumer);

