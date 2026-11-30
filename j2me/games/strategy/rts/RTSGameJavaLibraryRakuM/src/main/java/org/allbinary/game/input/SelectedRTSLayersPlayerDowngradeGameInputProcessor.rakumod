# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor;
my $jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor;

class org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor is org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor {

    submethod TWEAK() { $jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor or org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor;
        $jci_SelectedRTSLayersPlayerDowngradeGameInputProcessor = True;
        org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor.jclinit;
    }

    method initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor() {
        self;
    }
    method jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1($selectedRTSLayersPlayerGameInput is copy) {
        self.jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput);
        self.initFields_SelectedRTSLayersPlayerDowngradeGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_selectedRTSLayersPlayerGameInput.downgrade_0();
    }
}


JR.register('org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor', org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor);

