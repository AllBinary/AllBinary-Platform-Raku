# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::AnalogControllerVisitor;
my $jci_SingleAnalogControllerVisitor;

class org::allbinary::android::input::motion::SingleAnalogControllerVisitor is org::allbinary::android::input::motion::AnalogControllerVisitor {
    has $.jf_playerInputId is rw = 0;

    submethod TWEAK() { $jci_SingleAnalogControllerVisitor or org::allbinary::android::input::motion::SingleAnalogControllerVisitor.jclinit; }

    method jclinit() {
        return if $jci_SingleAnalogControllerVisitor;
        $jci_SingleAnalogControllerVisitor = True;
        org::allbinary::android::input::motion::AnalogControllerVisitor.jclinit;
    }

    method initFields_SingleAnalogControllerVisitor() {
        self;
    }
    method jinit_SingleAnalogControllerVisitor_1($playerInputId is copy) {
        self.jinit_AnalogControllerVisitor_0();
        self.initFields_SingleAnalogControllerVisitor();
        $!jf_playerInputId = $playerInputId;
        self;
    }
    method process_2($allbinaryLayerManager is copy, $analogLocationInputProcessor is copy) {
        my $analogLocationInput = JR.c('org::allbinary::game::input::analog::AnalogLocationInputFactory').getInstance_0().getInstanceForPlayer_1($!jf_playerInputId);
        $analogLocationInputProcessor.process_2($allbinaryLayerManager, $analogLocationInput);
    }
}


JR.register('org::allbinary::android::input::motion::SingleAnalogControllerVisitor', org::allbinary::android::input::motion::SingleAnalogControllerVisitor);

