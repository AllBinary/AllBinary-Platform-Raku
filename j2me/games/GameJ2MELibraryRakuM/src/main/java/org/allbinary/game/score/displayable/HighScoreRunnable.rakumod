# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ARunnable;
my $jci_HighScoreRunnable;

class org::allbinary::game::score::displayable::HighScoreRunnable is org::allbinary::thread::ARunnable {
    has $.jf_highScoresCanvas is rw = Any;

    submethod TWEAK() { $jci_HighScoreRunnable or org::allbinary::game::score::displayable::HighScoreRunnable.jclinit; }

    method jclinit() {
        return if $jci_HighScoreRunnable;
        $jci_HighScoreRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_HighScoreRunnable() {
        self;
    }
    method jinit_HighScoreRunnable_1($highScoresCanvas is copy) {
        self.jinit_ARunnable_0();
        self.initFields_HighScoreRunnable();
        $!jf_highScoresCanvas = $highScoresCanvas;
        self;
    }
    method run_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $highScoresCanvas = $!jf_highScoresCanvas;
        {
            my $isHTML = JR.c('org::allbinary::J2MEUtil').isHTML_0();
            if ((!$isHTML)) {
                while ((!$highScoresCanvas.jf_hasPainted)) {
                }
                $highScoresCanvas.jf_hasPainted = False;
            }
            my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $systemWrapper = JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0();
            my $currentTimeMillis = $systemWrapper.currentTimeMillis_0();
            $logUtil.putF_3($stringMaker.append_1('HighScoresCanvas - Request repaint to be sure: ').appendlong_1($currentTimeMillis).toString_0(), self, $commonStrings.jf_RUN);
            $highScoresCanvas.jf_repaintBehavior.onChangeRepaint_1($highScoresCanvas);
            if ((!$isHTML)) {
                while ((!$highScoresCanvas.jf_hasPainted)) {
                }
            }
            $stringMaker.delete_2(0, $stringMaker.length_0());
            $logUtil.putF_3($stringMaker.append_1('HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ').appendlong_1($currentTimeMillis).toString_0(), self, $commonStrings.jf_RUN);
            $highScoresCanvas.executeUpdate_0();
            CATCH { default {
                my $jcaughtN78817 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78817, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78817;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN78817);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::score::displayable::HighScoreRunnable', org::allbinary::game::score::displayable::HighScoreRunnable);

