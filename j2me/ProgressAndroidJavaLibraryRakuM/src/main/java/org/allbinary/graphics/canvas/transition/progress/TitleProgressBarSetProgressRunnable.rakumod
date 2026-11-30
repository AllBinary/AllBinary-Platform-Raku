# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressRunnable;
my $jci_TitleProgressBarSetProgressRunnable;

class org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable is org::allbinary::graphics::canvas::transition::progress::ProgressRunnable {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TitleProgressBarSetProgressRunnable or org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable.jclinit; }

    method jclinit() {
        return if $jci_TitleProgressBarSetProgressRunnable;
        $jci_TitleProgressBarSetProgressRunnable = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressRunnable.jclinit;
    }

    method initFields_TitleProgressBarSetProgressRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TitleProgressBarSetProgressRunnable_2($midletActivity is copy, $progressCanvas is copy) {
        self.jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        self.initFields_TitleProgressBarSetProgressRunnable();
        self;
    }
    method run_0() {
        {
            self.jf_midletActivity.onSetProgress_2(JR.d2i(self.jf_progressCanvas.getValue_0()), self.jf_progressCanvas.getText_0());
            CATCH { default {
                my $jcaughtN79347 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79347, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79347;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN79347);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable', org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable);

