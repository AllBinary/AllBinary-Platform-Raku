# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogLocationInputProcessor;

class org::allbinary::android::input::motion::AnalogLocationInputProcessor is java::lang::Object {

    submethod TWEAK() { $jci_AnalogLocationInputProcessor or org::allbinary::android::input::motion::AnalogLocationInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_AnalogLocationInputProcessor;
        $jci_AnalogLocationInputProcessor = True;
    }

    method initFields_AnalogLocationInputProcessor() {
        self;
    }

    method jinit_AnalogLocationInputProcessor_0() {
        self.jinit_Object_0();
        self.initFields_AnalogLocationInputProcessor();
        self;
    }
    method process_2($allbinaryLayerManager is copy, $analogLocationInput is copy) {
    }
}


JR.register('org::allbinary::android::input::motion::AnalogLocationInputProcessor', org::allbinary::android::input::motion::AnalogLocationInputProcessor);

