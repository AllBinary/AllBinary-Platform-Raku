# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::ScrollMapGameInputProcessor;
my $jci_ScrollMapRightGameInputProcessor;

class org::allbinary::game::input::ScrollMapRightGameInputProcessor is org::allbinary::game::input::ScrollMapGameInputProcessor {

    submethod TWEAK() { $jci_ScrollMapRightGameInputProcessor or org::allbinary::game::input::ScrollMapRightGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_ScrollMapRightGameInputProcessor;
        $jci_ScrollMapRightGameInputProcessor = True;
        org::allbinary::game::input::ScrollMapGameInputProcessor.jclinit;
    }

    method initFields_ScrollMapRightGameInputProcessor() {
        self;
    }
    method jinit_ScrollMapRightGameInputProcessor_1($scrollMapPlayerGameInput is copy) {
        self.jinit_ScrollMapGameInputProcessor_1($scrollMapPlayerGameInput);
        self.initFields_ScrollMapRightGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_scrollMapPlayerGameInput.right_0();
    }
}


JR.register('org::allbinary::game::input::ScrollMapRightGameInputProcessor', org::allbinary::game::input::ScrollMapRightGameInputProcessor);

