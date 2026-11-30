# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface;
my $jci_NullGameCanvasRunnable;
my $jsf_NullGameCanvasRunnable__NULL_GAME_CANVAS_RUNNABLE = Any;

class org::allbinary::game::displayable::canvas::NullGameCanvasRunnable is java::lang::Object does org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface {
    has $.jf_gameStateFactory is rw = Any;

    submethod TWEAK() { $jci_NullGameCanvasRunnable or org::allbinary::game::displayable::canvas::NullGameCanvasRunnable.jclinit; }

    method jclinit() {
        return if $jci_NullGameCanvasRunnable;
        $jci_NullGameCanvasRunnable = True;
        $jsf_NullGameCanvasRunnable__NULL_GAME_CANVAS_RUNNABLE = JR.c('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable').new.jinit_NullGameCanvasRunnable_0();
    }
    method jsget_NULL_GAME_CANVAS_RUNNABLE() is rw { $jci_NullGameCanvasRunnable or org::allbinary::game::displayable::canvas::NullGameCanvasRunnable.jclinit; $jsf_NullGameCanvasRunnable__NULL_GAME_CANVAS_RUNNABLE }

    method initFields_NullGameCanvasRunnable() {
        $!jf_gameStateFactory = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0();
        self;
    }

    method jinit_NullGameCanvasRunnable_0() {
        self.jinit_Object_0();
        self.initFields_NullGameCanvasRunnable();
        self;
    }
    method getTitle_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method isInitialized_0() {
        return False;
    }
    method isPaused_0() {
        return False;
    }
    method unPause_0() {
    }
    method pause_0() {
    }
    method isHighScoreSubmitted_0() {
        return False;
    }
    method setHighScoreSubmitted_1($highScoreSubmitted is copy) {
    }
    method processGameOver_0() {
    }
    method isGameOver_0() {
        return False;
    }
    method initCommands_1($cmdListener is copy) {
    }
    method getCurrentStateHashtable_0() {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method getLoadStateHashtable_0() {
        return JR.c('org::allbinary::logic::StdUtil').getInstance_0().jf_NULL_TABLE;
    }
    method setLoadStateHashtable_1($hashtable is copy) {
    }
    method getType_0() {
        return JR.i32(-1);
    }
    method setGameState_1($gameState is copy) {
    }
    method getGameState_0() {
        return $!jf_gameStateFactory.jf_NO_GAME_STATE;
    }
    method itemStateChanged_1($item is copy) {
    }
    method paint_1($graphics is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
    method isRunning_0() {
        return False;
    }
    method setRunning_1($isRunning is copy) {
    }
    method setThread_1($thread is copy) {
    }
    method run_0() {
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', org::allbinary::game::displayable::canvas::NullGameCanvasRunnable);

