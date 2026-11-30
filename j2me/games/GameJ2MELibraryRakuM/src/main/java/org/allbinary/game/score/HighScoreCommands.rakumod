# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoreCommands;
my $jsf_HighScoreCommands__instance = Any;

class org::allbinary::game::score::HighScoreCommands is java::lang::Object {
    has $.jf_DISPLAY is rw = Any;
    has $.jf_PERSONAL is rw = Any;
    has $.jf_WORLD is rw = Any;

    submethod TWEAK() { $jci_HighScoreCommands or org::allbinary::game::score::HighScoreCommands.jclinit; }

    method jclinit() {
        return if $jci_HighScoreCommands;
        $jci_HighScoreCommands = True;
        $jsf_HighScoreCommands__instance = JR.c('org::allbinary::game::score::HighScoreCommands').new.jinit_HighScoreCommands_0();
    }
    method jsget_instance() is rw { $jci_HighScoreCommands or org::allbinary::game::score::HighScoreCommands.jclinit; $jsf_HighScoreCommands__instance }

    method initFields_HighScoreCommands() {
        $!jf_DISPLAY = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Scores', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_PERSONAL = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('Personal', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        $!jf_WORLD = JR.c('javax::microedition::lcdui::Command').new.jinit_Command_4('World', JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('javax::microedition::lcdui::Command').jsget_SCREEN, 1);
        self;
    }

    method jinit_HighScoreCommands_0() {
        self.jinit_Object_0();
        self.initFields_HighScoreCommands();
        self;
    }
    method getInstance_0() {
        $jci_HighScoreCommands or org::allbinary::game::score::HighScoreCommands.jclinit;
        return $jsf_HighScoreCommands__instance;
    }
}


JR.register('org::allbinary::game::score::HighScoreCommands', org::allbinary::game::score::HighScoreCommands);

