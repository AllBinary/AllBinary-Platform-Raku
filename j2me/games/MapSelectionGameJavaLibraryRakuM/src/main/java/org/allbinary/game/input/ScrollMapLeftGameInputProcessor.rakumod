# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::ScrollMapGameInputProcessor;
my $jci_ScrollMapLeftGameInputProcessor;

class org::allbinary::game::input::ScrollMapLeftGameInputProcessor is org::allbinary::game::input::ScrollMapGameInputProcessor {

    submethod TWEAK() { $jci_ScrollMapLeftGameInputProcessor or org::allbinary::game::input::ScrollMapLeftGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapLeftGameInputProcessor;
        $jci_ScrollMapLeftGameInputProcessor = True;
        org::allbinary::game::input::ScrollMapGameInputProcessor.jclinit;
    }

    method initFields_ScrollMapLeftGameInputProcessor() {
        self;
    }
    method jinit_ScrollMapLeftGameInputProcessor_1($scrollMapPlayerGameInput is copy) {
        self.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        self.initFields_ScrollMapLeftGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_scrollMapPlayerGameInput.left_0();
    }
}


JR.register('org::allbinary::game::input::ScrollMapLeftGameInputProcessor', org::allbinary::game::input::ScrollMapLeftGameInputProcessor);

