# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_EndGameProcessor;

class org::allbinary::game::displayable::canvas::EndGameProcessor is org::allbinary::canvas::Processor {
    has $.jf_gameStateFactory is rw = Any;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_WAIT is rw = 0;

    submethod TWEAK() { $jci_EndGameProcessor or org::allbinary::game::displayable::canvas::EndGameProcessor.jclinit; }

    method jclinit() {
        return if $jci_EndGameProcessor;
        $jci_EndGameProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_EndGameProcessor() {
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        $!jf_WAIT = 5000;
        self;
    }
    method jinit_EndGameProcessor_1($gameCanvas is copy) {
        self.jinit_Processor_0();
        self.initFields_EndGameProcessor();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
        if ($!jf_gameCanvas.isHighScoreSubmitted_0()) {
            if ($!jf_gameCanvas.getGameStateTimeHelper_0().isElapsedTNT_1($!jf_WAIT)) {
                if ((JR.same($!jf_gameCanvas.getGameState_0(), $!jf_gameStateFactory.jf_SHOW_END_RESULT_GAME_STATE))) {
                    my $highScoresBase = $!jf_gameCanvas.jf_highScoresHelper;
                    my $highScores = $highScoresBase.getSelectedHighScores_0();
                    if ((!JR.same($highScores, JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0()))) {
                        $highScoresBase.selectHighScores_0();
                        $!jf_gameCanvas.getRealHighScoresPaintable_0().setHighScores_1($highScores);
                        $!jf_gameCanvas.setGameState_1($!jf_gameStateFactory.jf_SHOW_HIGH_SCORE_GAME_STATE);
                        $!jf_gameCanvas.setHighScoresPaintable_1($!jf_gameCanvas.getRealHighScoresPaintable_0());
                    }
                } elsif ((JR.same($!jf_gameCanvas.getGameState_0(), $!jf_gameStateFactory.jf_SHOW_HIGH_SCORE_GAME_STATE))) {
                    $!jf_gameCanvas.setGameState_1($!jf_gameStateFactory.jf_SHOW_END_RESULT_GAME_STATE);
                    $!jf_gameCanvas.setHighScoresPaintable_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
                }
            }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::EndGameProcessor', org::allbinary::game::displayable::canvas::EndGameProcessor);

