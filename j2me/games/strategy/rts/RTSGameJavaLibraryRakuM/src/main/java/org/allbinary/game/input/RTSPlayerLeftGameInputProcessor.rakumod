# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSPlayerGameInputProcessor;
my $jci_RTSPlayerLeftGameInputProcessor;

class org::allbinary::game::input::RTSPlayerLeftGameInputProcessor is org::allbinary::game::input::RTSPlayerGameInputProcessor {

    submethod TWEAK() { $jci_RTSPlayerLeftGameInputProcessor or org::allbinary::game::input::RTSPlayerLeftGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_RTSPlayerLeftGameInputProcessor;
        $jci_RTSPlayerLeftGameInputProcessor = True;
        org::allbinary::game::input::RTSPlayerGameInputProcessor.jclinit;
    }

    method initFields_RTSPlayerLeftGameInputProcessor() {
        self;
    }
    method jinit_RTSPlayerLeftGameInputProcessor_1($rtsPlayerGameInput is copy) {
        self.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        self.initFields_RTSPlayerLeftGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_rtsPlayerGameInput.left_0();
    }
}


JR.register('org::allbinary::game::input::RTSPlayerLeftGameInputProcessor', org::allbinary::game::input::RTSPlayerLeftGameInputProcessor);

