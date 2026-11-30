# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_AnalogControllerConfigurationEventListenerInterface;

role org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AnalogControllerConfigurationEventListenerInterface;
        $jci_AnalogControllerConfigurationEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface', org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface);
JR.register('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface_jstatics', org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventListenerInterface_jstatics);
#jdeclare: onAnalogControllerConfigurationEvent_1

