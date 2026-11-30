# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
need org::allbinary::graphics::paint::PaintableInterface;
need javax::microedition::lcdui::ItemStateListener;
need org::allbinary::game::state::GameStateCompositeInterface;
my $jci_GameCanvasRunnableInterface;

role org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface does org::allbinary::thread::RunnableInterface does org::allbinary::graphics::paint::PaintableInterface does javax::microedition::lcdui::ItemStateListener does org::allbinary::game::state::GameStateCompositeInterface {
}

class org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameCanvasRunnableInterface;
        $jci_GameCanvasRunnableInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface', org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface);
JR.register('org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface_jstatics', org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface_jstatics);
#jdeclare: getTitle_0 isInitialized_0 isPaused_0 unPause_0 pause_0 isHighScoreSubmitted_0 setHighScoreSubmitted_1 processGameOver_0 isGameOver_0 initCommands_1 getCurrentStateHashtable_0 getLoadStateHashtable_0 setLoadStateHashtable_1 getType_0

