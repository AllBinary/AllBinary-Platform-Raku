# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressRunnable;
my $jci_ShowTitleProgressBarRunnable;

class org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable is org::allbinary::graphics::canvas::transition::progress::ProgressRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_FADE_IN_HALF is rw = Any;

    submethod TWEAK() { $jci_ShowTitleProgressBarRunnable or org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable.jclinit; }

    method jclinit() {
        return if $jci_ShowTitleProgressBarRunnable;
        $jci_ShowTitleProgressBarRunnable = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressRunnable.jclinit;
    }

    method initFields_ShowTitleProgressBarRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_FADE_IN_HALF = [JR.c('org::allbinary::animation::transition::TransistionTypes').getInstance_0().jf_FADE_IN_TO_HALF_ALPHA, JR.c('org::allbinary::animation::transition::TransistionTypes').getInstance_0().jf_FADE_IN_FROM_HALF_ALPHA,];
        self;
    }
    method jinit_ShowTitleProgressBarRunnable_2($midletActivity is copy, $progressCanvas is copy) {
        self.jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        self.initFields_ShowTitleProgressBarRunnable();
        self;
    }
    method run_0() {
        {
            self.jf_midletActivity.onShowProgress_2(False, $!jf_FADE_IN_HALF);
            CATCH { default {
                my $jcaughtN79536 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79536, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79536;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN79536);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable', org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable);

