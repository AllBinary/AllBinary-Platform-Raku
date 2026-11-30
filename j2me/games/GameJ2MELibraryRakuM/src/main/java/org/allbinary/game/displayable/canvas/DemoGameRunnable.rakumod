# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_DemoGameRunnable;

class org::allbinary::game::displayable::canvas::DemoGameRunnable is org::allbinary::game::displayable::canvas::GameRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_demoCanvas is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_DemoGameRunnable or org::allbinary::game::displayable::canvas::DemoGameRunnable.jclinit; }

    method jclinit() {
        return if $jci_DemoGameRunnable;
        $jci_DemoGameRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
    }

    method initFields_DemoGameRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_DemoGameRunnable_1($demoCanvas is copy) {
        self.jinit_GameRunnable_0();
        self.initFields_DemoGameRunnable();
        $!jf_demoCanvas = $demoCanvas;
        self;
    }
    method run_0() {
        {
            $!jf_demoCanvas.getLoopTimeHelperP_0().setStartTime_1($!jf_gameTickTimeDelayHelper.setStartTime_0());
            $!jf_demoCanvas.processGame_0();
            CATCH { default {
                my $jcaughtN82120 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82120, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82120;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN82120);
                }
            } }
        }
    }
    method processLoopSleep_0() {
        $!jf_demoCanvas.processLoopSleep_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoGameRunnable', org::allbinary::game::displayable::canvas::DemoGameRunnable);

