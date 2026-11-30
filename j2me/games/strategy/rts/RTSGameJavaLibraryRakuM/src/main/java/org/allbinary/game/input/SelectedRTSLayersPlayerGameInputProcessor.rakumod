# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInputProcessor;
my $jci_SelectedRTSLayersPlayerGameInputProcessor;

class org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor is org::allbinary::game::input::GameInputProcessor {
    has $.jf_selectedRTSLayersPlayerGameInput is rw = Any;

    submethod TWEAK() { $jci_SelectedRTSLayersPlayerGameInputProcessor or org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SelectedRTSLayersPlayerGameInputProcessor;
        $jci_SelectedRTSLayersPlayerGameInputProcessor = True;
        org::allbinary::game::input::GameInputProcessor.jclinit;
    }

    method initFields_SelectedRTSLayersPlayerGameInputProcessor() {
        self;
    }
    method jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput is copy) {
        self.jinit_GameInputProcessor_0();
        self.initFields_SelectedRTSLayersPlayerGameInputProcessor();
        $!jf_selectedRTSLayersPlayerGameInput = $selectedRTSLayersPlayerGameInput;
        self;
    }
}


JR.register('org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor', org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor);

