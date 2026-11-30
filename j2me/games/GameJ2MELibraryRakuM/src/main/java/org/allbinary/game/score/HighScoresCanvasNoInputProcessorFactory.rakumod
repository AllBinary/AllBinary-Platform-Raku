# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface;
my $jci_HighScoresCanvasNoInputProcessorFactory;

class org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory is java::lang::Object does org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface {

    submethod TWEAK() { $jci_HighScoresCanvasNoInputProcessorFactory or org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_HighScoresCanvasNoInputProcessorFactory;
        $jci_HighScoresCanvasNoInputProcessorFactory = True;
    }

    method initFields_HighScoresCanvasNoInputProcessorFactory() {
        self;
    }

    method jinit_HighScoresCanvasNoInputProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_HighScoresCanvasNoInputProcessorFactory();
        self;
    }
    method getInstance_1($highScoresCanvas is copy) {
        return JR.c('org::allbinary::game::score::HighScoresCanvasInputProcessor').new.jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas);
    }
}


JR.register('org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory', org::allbinary::game::score::HighScoresCanvasNoInputProcessorFactory);

