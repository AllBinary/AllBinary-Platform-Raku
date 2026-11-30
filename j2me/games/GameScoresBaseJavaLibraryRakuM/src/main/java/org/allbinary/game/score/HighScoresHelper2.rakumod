# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresHelperBase;
my $jci_HighScoresHelper2;

class org::allbinary::game::score::HighScoresHelper2 is org::allbinary::game::score::HighScoresHelperBase {
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_selectedHighScores is rw = Any;

    submethod TWEAK() { $jci_HighScoresHelper2 or org::allbinary::game::score::HighScoresHelper2.jclinit; }

    method jclinit() {
        return if $jci_HighScoresHelper2;
        $jci_HighScoresHelper2 = True;
        org::allbinary::game::score::HighScoresHelperBase.jclinit;
    }

    method initFields_HighScoresHelper2() {
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstanceAt_2(0, 0);
        $!jf_selectedHighScores = JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0();
        self;
    }

    method jinit_HighScoresHelper2_0() {
        self.jinit_HighScoresHelperBase_0();
        self.initFields_HighScoresHelper2();
        self;
    }
    method setSelectedHighScores_1($selectedHighScores is copy) {
        $!jf_selectedHighScores = $selectedHighScores;
    }
    method getSelectedHighScores_0() {
        return $!jf_selectedHighScores;
    }
    method setHighScoresArray_1($highScoresArrayP is copy) {
        self.org::allbinary::game::score::HighScoresHelperBase::setHighScoresArray_1($highScoresArrayP);
        $!jf_circularIndexUtil.setSize_1(self.jf_highScoresArrayP.elems);
        self.selectHighScores_0();
    }
    method selectHighScores_0() {
        if ((self.jf_highScoresArrayP.elems == 0)) {
            self.setSelectedHighScores_1(JR.c('org::allbinary::game::score::NullHighScoresSingletonFactory').getInstance_0());
            return;
        }
        $!jf_circularIndexUtil.next_0();
        my $highScores = self.jf_highScoresArrayP[$!jf_circularIndexUtil.getIndex_0()];
        my $index = 0;
        while ((($highScores.getTotal_0() < 1) && ($index < self.jf_highScoresArrayP.elems))) {
            $highScores = self.jf_highScoresArrayP[$!jf_circularIndexUtil.next_0()];
            JR.inc('INT', $index, 1);
        }
        self.setSelectedHighScores_1($highScores);
    }
}


JR.register('org::allbinary::game::score::HighScoresHelper2', org::allbinary::game::score::HighScoresHelper2);

