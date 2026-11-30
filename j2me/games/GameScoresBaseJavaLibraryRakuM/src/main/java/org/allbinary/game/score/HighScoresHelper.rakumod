# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresHelperBase;
my $jci_HighScoresHelper;

class org::allbinary::game::score::HighScoresHelper is org::allbinary::game::score::HighScoresHelperBase {
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_lastIndex is rw = 0;

    submethod TWEAK() { $jci_HighScoresHelper or org::allbinary::game::score::HighScoresHelper.jclinit; }

    method jclinit() {
        return if $jci_HighScoresHelper;
        $jci_HighScoresHelper = True;
        org::allbinary::game::score::HighScoresHelperBase.jclinit;
    }

    method initFields_HighScoresHelper() {
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstanceAt_2(0, 0);
        $!jf_lastIndex = JR.i32(-1);
        self;
    }

    method jinit_HighScoresHelper_0() {
        self.jinit_HighScoresHelperBase_0();
        self.initFields_HighScoresHelper();
        self;
    }
    method setHighScoresArray_1($highScoresArrayP is copy) {
        self.org::allbinary::game::score::HighScoresHelperBase::setHighScoresArray_1($highScoresArrayP);
        $!jf_circularIndexUtil.setSize_1(self.jf_highScoresArrayP.elems);
    }
    method getNextHighScores_0() {
        my $highScores = self.jf_highScoresArrayP[$!jf_circularIndexUtil.getIndex_0()];
        my $index = 0;
        while ((((($highScores.getTotal_0() < 1) || ($!jf_lastIndex == $!jf_circularIndexUtil.getIndex_0()))) && ($index < self.jf_highScoresArrayP.elems))) {
            $!jf_circularIndexUtil.next_0();
            $highScores = self.jf_highScoresArrayP[$!jf_circularIndexUtil.getIndex_0()];
            JR.inc('INT', $index, 1);
        }
        $!jf_lastIndex = $!jf_circularIndexUtil.getIndex_0();
        return $highScores;
    }
    method isAnyHighScores_0() {
        if ((self.jf_highScoresArrayP.elems < 1)) {
            return False;
        }
        my $anyScores = False;
        my $highScores = Any;
        {
            my $index = JR.i32(self.jf_highScoresArrayP.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $highScores = self.jf_highScoresArrayP[$index];
            if (($highScores.getTotal_0() > 0)) {
                $anyScores = True;
            }
        }
        }
        return $anyScores;
    }
}


JR.register('org::allbinary::game::score::HighScoresHelper', org::allbinary::game::score::HighScoresHelper);

