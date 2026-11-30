# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_AnalogControllerConfigurationEvent;

class org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent is org::allbinary::logic::util::event::AllBinaryEventObject {

    submethod TWEAK() { $jci_AnalogControllerConfigurationEvent or org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent.jclinit; }

    method jclinit() {
        return if $jci_AnalogControllerConfigurationEvent;
        $jci_AnalogControllerConfigurationEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_AnalogControllerConfigurationEvent() {
        self;
    }
    method jinit_AnalogControllerConfigurationEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_AnalogControllerConfigurationEvent();
        self;
    }
}


JR.register('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent', org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent);

