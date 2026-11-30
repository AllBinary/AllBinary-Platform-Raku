# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoreCommandsBaseFactory;
my $jci_HighScoreCommandsFactory;
my $jsf_HighScoreCommandsFactory__instance = Any;

class org::allbinary::game::score::HighScoreCommandsFactory is org::allbinary::game::score::HighScoreCommandsBaseFactory {

    submethod TWEAK() { $jci_HighScoreCommandsFactory or org::allbinary::game::score::HighScoreCommandsFactory.jclinit; }

    method jclinit() {
        return if $jci_HighScoreCommandsFactory;
        $jci_HighScoreCommandsFactory = True;
        org::allbinary::game::score::HighScoreCommandsBaseFactory.jclinit;
        $jsf_HighScoreCommandsFactory__instance = JR.c('org::allbinary::game::score::HighScoreCommandsFactory').new.jinit_HighScoreCommandsFactory_0();
    }
    method jsget_instance() is rw { $jci_HighScoreCommandsFactory or org::allbinary::game::score::HighScoreCommandsFactory.jclinit; $jsf_HighScoreCommandsFactory__instance }

    method initFields_HighScoreCommandsFactory() {
        self;
    }
    method getInstance_0() {
        $jci_HighScoreCommandsFactory or org::allbinary::game::score::HighScoreCommandsFactory.jclinit;
        return $jsf_HighScoreCommandsFactory__instance;
    }
    method jinit_HighScoreCommandsFactory_0() {
        self.jinit_HighScoreCommandsBaseFactory_1([JR.c('org::allbinary::game::score::HighScoreCommands').getInstance_0().jf_PERSONAL, JR.c('org::allbinary::game::score::HighScoreCommands').getInstance_0().jf_WORLD,]);
        self.initFields_HighScoreCommandsFactory();
        self;
    }
}


JR.register('org::allbinary::game::score::HighScoreCommandsFactory', org::allbinary::game::score::HighScoreCommandsFactory);

