# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
my $jci_HighScoresCanvasInputProcessor;

class org::allbinary::game::score::HighScoresCanvasInputProcessor is org::allbinary::game::input::PlayerGameInput {
    has $.jf_highScoresCanvas is rw = Any;

    submethod TWEAK() { $jci_HighScoresCanvasInputProcessor or org::allbinary::game::score::HighScoresCanvasInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_HighScoresCanvasInputProcessor;
        $jci_HighScoresCanvasInputProcessor = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_HighScoresCanvasInputProcessor() {
        self;
    }
    method jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas is copy) {
        self.jinit_PlayerGameInput_3(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), JR.i32(-1));
        self.initFields_HighScoresCanvasInputProcessor();
        $!jf_highScoresCanvas = $highScoresCanvas;
        self;
    }
    method open_0() {
    }
    method close_0() {
    }
    method onPressGameKeyEvent_1($gameKeyEvent is copy) {
        self.org::allbinary::game::input::PlayerGameInput::onPressGameKeyEvent_1($gameKeyEvent);
        self.update_0();
    }
    method onDownGameKeyEvent_1($gameKeyEvent is copy) {
        self.org::allbinary::game::input::PlayerGameInput::onDownGameKeyEvent_1($gameKeyEvent);
        self.update_0();
    }
    method onUpGameKeyEvent_1($gameKeyEvent is copy) {
        self.org::allbinary::game::input::PlayerGameInput::onUpGameKeyEvent_1($gameKeyEvent);
        self.update_0();
    }
    method paint_1($graphics is copy) {
    }
    method getHighScoresCanvas_0() {
        return $!jf_highScoresCanvas;
    }
}


JR.register('org::allbinary::game::score::HighScoresCanvasInputProcessor', org::allbinary::game::score::HighScoresCanvasInputProcessor);

