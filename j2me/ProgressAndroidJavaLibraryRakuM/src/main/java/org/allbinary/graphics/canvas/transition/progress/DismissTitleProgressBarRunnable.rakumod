# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::canvas::transition::progress::ProgressRunnable;
my $jci_DismissTitleProgressBarRunnable;

class org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable is org::allbinary::graphics::canvas::transition::progress::ProgressRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_ZOOM_OUT_AND_IN is rw = Any;

    submethod TWEAK() { $jci_DismissTitleProgressBarRunnable or org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable.jclinit; }

    method jclinit() {
        return if $jci_DismissTitleProgressBarRunnable;
        $jci_DismissTitleProgressBarRunnable = True;
        org::allbinary::graphics::canvas::transition::progress::ProgressRunnable.jclinit;
    }

    method initFields_DismissTitleProgressBarRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_ZOOM_OUT_AND_IN = [JR.c('org::allbinary::animation::transition::TransistionTypes').getInstance_0().jf_ZOOM_OUT, JR.c('org::allbinary::animation::transition::TransistionTypes').getInstance_0().jf_ZOOM_IN,];
        self;
    }
    method jinit_DismissTitleProgressBarRunnable_2($midletActivity is copy, $progressCanvas is copy) {
        self.jinit_ProgressRunnable_2($midletActivity, $progressCanvas);
        self.initFields_DismissTitleProgressBarRunnable();
        self;
    }
    method run_0() {
        {
            self.jf_midletActivity.onDismissProgress_1($!jf_ZOOM_OUT_AND_IN);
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


JR.register('org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable', org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable);

