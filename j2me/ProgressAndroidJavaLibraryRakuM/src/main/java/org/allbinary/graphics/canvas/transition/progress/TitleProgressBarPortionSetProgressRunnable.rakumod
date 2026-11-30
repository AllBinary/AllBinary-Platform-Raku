# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressRunnable;
my $jci_TitleProgressBarPortionSetProgressRunnable;

class org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable is org::allbinary::graphics::canvas::transition::progress::ProgressRunnable {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TitleProgressBarPortionSetProgressRunnable or org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable.jclinit; }

    method jclinit() {
        return if $jci_TitleProgressBarPortionSetProgressRunnable;
        $jci_TitleProgressBarPortionSetProgressRunnable = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressRunnable.jclinit;
    }

    method initFields_TitleProgressBarPortionSetProgressRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TitleProgressBarPortionSetProgressRunnable_2($midletActivity is copy, $progressCanvas is copy) {
        self.jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        self.initFields_TitleProgressBarPortionSetProgressRunnable();
        self;
    }
    method run_0() {
        {
            my $progressCanvas = self.jf_progressCanvas;
            self.jf_midletActivity.onSetProgress_2(JR.d2i((JR.f32(self.jf_progressCanvas.getValue_0() + JR.f32(JR.ddiv(self.jf_progressCanvas.getMaxValue_0(), JR.f32($progressCanvas.getPortion_0())))))), self.jf_progressCanvas.getText_0());
            CATCH { default {
                my $jcaughtN80437 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80437, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80437;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN80437);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable', org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable);

