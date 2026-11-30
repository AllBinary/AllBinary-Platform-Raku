# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_SaveHighScoreRunnable;

class org::allbinary::game::displayable::canvas::SaveHighScoreRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_progressCanvas is rw = Any;
    has $.jf_isLast is rw = False;
    has $.jf_textBox is rw = Any;

    submethod TWEAK() { $jci_SaveHighScoreRunnable or org::allbinary::game::displayable::canvas::SaveHighScoreRunnable.jclinit; }

    method jclinit() {
        return if $jci_SaveHighScoreRunnable;
        $jci_SaveHighScoreRunnable = True;
    }

    method initFields_SaveHighScoreRunnable() {
        $!jf_progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        self;
    }
    method jinit_SaveHighScoreRunnable_2($isLast is copy, $textBox is copy) {
        self.jinit_Object_0();
        self.initFields_SaveHighScoreRunnable();
        $!jf_isLast = $isLast;
        $!jf_textBox = $textBox;
        self;
    }
    method run_0() {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            if ($!jf_isLast) {
                $!jf_textBox.submit_0();
            } else {
                $!jf_textBox.saveHighScore_0();
            }
            CATCH { default {
                my $jcaughtN82649 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82649, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82649;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'run', $e);
            $!jf_progressCanvas.end_0();
                } else {
                    JR.throw($jcaughtN82649);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::SaveHighScoreRunnable', org::allbinary::game::displayable::canvas::SaveHighScoreRunnable);

