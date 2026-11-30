# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface;
my $jci_HighScoresCanvasChangeLevelInputProcessorFactory;

class org::allbinary::game::score::HighScoresCanvasChangeLevelInputProcessorFactory is java::lang::Object does org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface {

    submethod TWEAK() { $jci_HighScoresCanvasChangeLevelInputProcessorFactory or org::allbinary::game::score::HighScoresCanvasChangeLevelInputProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_HighScoresCanvasChangeLevelInputProcessorFactory;
        $jci_HighScoresCanvasChangeLevelInputProcessorFactory = True;
    }

    method initFields_HighScoresCanvasChangeLevelInputProcessorFactory() {
        self;
    }

    method jinit_HighScoresCanvasChangeLevelInputProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_HighScoresCanvasChangeLevelInputProcessorFactory();
        self;
    }
    method getInstance_1($highScoresCanvas is copy) {
        return JR.c('org::allbinary::game::score::HighScoresCanvasLevelChangeInputProcessor').new.jinit_HighScoresCanvasLevelChangeInputProcessor_1($highScoresCanvas);
    }
}


JR.register('org::allbinary::game::score::HighScoresCanvasChangeLevelInputProcessorFactory', org::allbinary::game::score::HighScoresCanvasChangeLevelInputProcessorFactory);

