# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSPlayerGameInputProcessor;
my $jci_RTSPlayerRightGameInputProcessor;

class org::allbinary::game::input::RTSPlayerRightGameInputProcessor is org::allbinary::game::input::RTSPlayerGameInputProcessor {

    submethod TWEAK() { $jci_RTSPlayerRightGameInputProcessor or org::allbinary::game::input::RTSPlayerRightGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_RTSPlayerRightGameInputProcessor;
        $jci_RTSPlayerRightGameInputProcessor = True;
        org::allbinary::game::input::RTSPlayerGameInputProcessor.jclinit;
    }

    method initFields_RTSPlayerRightGameInputProcessor() {
        self;
    }
    method jinit_RTSPlayerRightGameInputProcessor_1($rtsPlayerGameInput is copy) {
        self.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        self.initFields_RTSPlayerRightGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_rtsPlayerGameInput.right_0();
    }
}


JR.register('org::allbinary::game::input::RTSPlayerRightGameInputProcessor', org::allbinary::game::input::RTSPlayerRightGameInputProcessor);

