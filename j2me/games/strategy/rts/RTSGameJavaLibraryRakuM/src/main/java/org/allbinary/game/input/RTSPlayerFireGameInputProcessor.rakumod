# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSPlayerGameInputProcessor;
my $jci_RTSPlayerFireGameInputProcessor;

class org::allbinary::game::input::RTSPlayerFireGameInputProcessor is org::allbinary::game::input::RTSPlayerGameInputProcessor {

    submethod TWEAK() { $jci_RTSPlayerFireGameInputProcessor or org::allbinary::game::input::RTSPlayerFireGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_RTSPlayerFireGameInputProcessor;
        $jci_RTSPlayerFireGameInputProcessor = True;
        org::allbinary::game::input::RTSPlayerGameInputProcessor.jclinit;
    }

    method initFields_RTSPlayerFireGameInputProcessor() {
        self;
    }
    method jinit_RTSPlayerFireGameInputProcessor_1($rtsPlayerGameInput is copy) {
        self.jinit_RTSPlayerGameInputProcessor_1($rtsPlayerGameInput);
        self.initFields_RTSPlayerFireGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_rtsPlayerGameInput.addForRemoval_1($gameKeyEvent);
    }
}


JR.register('org::allbinary::game::input::RTSPlayerFireGameInputProcessor', org::allbinary::game::input::RTSPlayerFireGameInputProcessor);

