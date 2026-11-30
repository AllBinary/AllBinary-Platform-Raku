# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::ScrollMapGameInputProcessor;
my $jci_ScrollMapUpGameInputProcessor;

class org::allbinary::game::input::ScrollMapUpGameInputProcessor is org::allbinary::game::input::ScrollMapGameInputProcessor {

    submethod TWEAK() { $jci_ScrollMapUpGameInputProcessor or org::allbinary::game::input::ScrollMapUpGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapUpGameInputProcessor;
        $jci_ScrollMapUpGameInputProcessor = True;
        org::allbinary::game::input::ScrollMapGameInputProcessor.jclinit;
    }

    method initFields_ScrollMapUpGameInputProcessor() {
        self;
    }
    method jinit_ScrollMapUpGameInputProcessor_1($scrollMapPlayerGameInput is copy) {
        self.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        self.initFields_ScrollMapUpGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_scrollMapPlayerGameInput.up_0();
    }
}


JR.register('org::allbinary::game::input::ScrollMapUpGameInputProcessor', org::allbinary::game::input::ScrollMapUpGameInputProcessor);

