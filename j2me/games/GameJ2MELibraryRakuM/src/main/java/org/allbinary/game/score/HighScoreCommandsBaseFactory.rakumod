# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_HighScoreCommandsBaseFactory;

class org::allbinary::game::score::HighScoreCommandsBaseFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_HIGH_SCORE_COMMANDS is rw = Any;

    submethod TWEAK() { $jci_HighScoreCommandsBaseFactory or org::allbinary::game::score::HighScoreCommandsBaseFactory.jclinit; }

    method jclinit() {
        return if $jci_HighScoreCommandsBaseFactory;
        $jci_HighScoreCommandsBaseFactory = True;
    }

    method initFields_HighScoreCommandsBaseFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_HighScoreCommandsBaseFactory_1($HIGH_SCORE_COMMANDS is copy) {
        self.jinit_Object_0();
        self.initFields_HighScoreCommandsBaseFactory();
        $!jf_HIGH_SCORE_COMMANDS = $HIGH_SCORE_COMMANDS;
        self;
    }
    method isHighScoreCommand_1($command is copy) {
        {
            my $index = JR.i32($!jf_HIGH_SCORE_COMMANDS.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if ((JR.same($command, $!jf_HIGH_SCORE_COMMANDS[$index]))) {
                return True;
            }
        }
        }
        return False;
    }
    method getIndex_1($command is copy) {
        {
            my $index = JR.i32($!jf_HIGH_SCORE_COMMANDS.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if ((JR.same($command, $!jf_HIGH_SCORE_COMMANDS[$index]))) {
                return $index;
            }
        }
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such Command'));
    }
}


JR.register('org::allbinary::game::score::HighScoreCommandsBaseFactory', org::allbinary::game::score::HighScoreCommandsBaseFactory);

