# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::ScrollMapGameInputProcessor;
my $jci_ScrollMapDownGameInputProcessor;

class org::allbinary::game::input::ScrollMapDownGameInputProcessor is org::allbinary::game::input::ScrollMapGameInputProcessor {

    submethod TWEAK() { $jci_ScrollMapDownGameInputProcessor or org::allbinary::game::input::ScrollMapDownGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapDownGameInputProcessor;
        $jci_ScrollMapDownGameInputProcessor = True;
        org::allbinary::game::input::ScrollMapGameInputProcessor.jclinit;
    }

    method initFields_ScrollMapDownGameInputProcessor() {
        self;
    }
    method jinit_ScrollMapDownGameInputProcessor_1($scrollMapPlayerGameInput is copy) {
        self.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        self.initFields_ScrollMapDownGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_scrollMapPlayerGameInput.down_0();
    }
}


JR.register('org::allbinary::game::input::ScrollMapDownGameInputProcessor', org::allbinary::game::input::ScrollMapDownGameInputProcessor);

