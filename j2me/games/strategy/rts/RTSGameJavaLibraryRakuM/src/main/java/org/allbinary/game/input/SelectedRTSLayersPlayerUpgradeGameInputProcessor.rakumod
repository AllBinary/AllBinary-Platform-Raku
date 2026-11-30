# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor;
my $jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor;

class org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor is org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor {

    submethod TWEAK() { $jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor or org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor;
        $jci_SelectedRTSLayersPlayerUpgradeGameInputProcessor = True;
        org::allbinary::game::input::SelectedRTSLayersPlayerGameInputProcessor.jclinit;
    }

    method initFields_SelectedRTSLayersPlayerUpgradeGameInputProcessor() {
        self;
    }
    method jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1($selectedRTSLayersPlayerGameInput is copy) {
        self.jinit_SelectedRTSLayersPlayerGameInputProcessor_1($selectedRTSLayersPlayerGameInput);
        self.initFields_SelectedRTSLayersPlayerUpgradeGameInputProcessor();
        self;
    }
    method processEvent_2($allbinaryLayerManager is copy, $gameKeyEvent is copy) {
        self.jf_selectedRTSLayersPlayerGameInput.upgrade_0();
    }
}


JR.register('org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor', org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor);

