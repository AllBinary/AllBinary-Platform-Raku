# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresFactoryInterface;
my $jci_HighScoresBase;

class org::allbinary::game::score::HighScoresBase is java::lang::Object does org::allbinary::game::score::HighScoresFactoryInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_HighScoresBase or org::allbinary::game::score::HighScoresBase.jclinit; }

    method jclinit() {
        return if $jci_HighScoresBase;
        $jci_HighScoresBase = True;
    }

    method initFields_HighScoresBase() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_HighScoresBase_0() {
        self.jinit_Object_0();
        self.initFields_HighScoresBase();
        self;
    }
    method fetchHighScores_2($gameInfo is copy, $highScoresResultsListener is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method fetchHighScoresPreload_3($gameInfo is copy, $highScoresResultsListener is copy, $preload is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method createHighScoresHelper_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::score::HighScoresBase', org::allbinary::game::score::HighScoresBase);

