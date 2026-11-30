# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresHelperBaseInterface;
my $jci_HighScoresHelperBase;

class org::allbinary::game::score::HighScoresHelperBase is java::lang::Object does org::allbinary::game::score::HighScoresHelperBaseInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_highScoresArrayP is rw = Any;

    submethod TWEAK() { $jci_HighScoresHelperBase or org::allbinary::game::score::HighScoresHelperBase.jclinit; }

    method jclinit() {
        return if $jci_HighScoresHelperBase;
        $jci_HighScoresHelperBase = True;
    }

    method initFields_HighScoresHelperBase() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_highScoresArrayP = JR.c('org::allbinary::game::score::LastFetchHighScoresFactory').getInstance_0().jf_highScoresArray;
        self;
    }

    method jinit_HighScoresHelperBase_0() {
        self.jinit_Object_0();
        self.initFields_HighScoresHelperBase();
        self;
    }
    method setHighScoresArray_1($highScoresArrayP is copy) {
        if ((($highScoresArrayP).defined)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonStrings.jf_START).appendint_1($highScoresArrayP.elems).toString_0(), self, 'setHighScoresArray');
        } else {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, 'setHighScoresArray');
        }
        $!jf_highScoresArrayP = $highScoresArrayP;
    }
    method getNextHighScores_0() {
        return JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0();
    }
    method isAnyHighScores_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setSelectedHighScores_1($selectedHighScores is copy) {
    }
    method getSelectedHighScores_0() {
        return JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0();
    }
    method getHighScoresArray_0() {
        return $!jf_highScoresArrayP;
    }
    method selectHighScores_0() {
    }
}


JR.register('org::allbinary::game::score::HighScoresHelperBase', org::allbinary::game::score::HighScoresHelperBase);

