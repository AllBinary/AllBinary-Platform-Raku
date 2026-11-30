# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_RunnableCanvasSingleThreadStartRunnable;

class org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable is org::allbinary::game::displayable::canvas::GameRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_runnableCanvas is rw = Any;

    submethod TWEAK() { $jci_RunnableCanvasSingleThreadStartRunnable or org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable.jclinit; }

    method jclinit() {
        return if $jci_RunnableCanvasSingleThreadStartRunnable;
        $jci_RunnableCanvasSingleThreadStartRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
    }

    method initFields_RunnableCanvasSingleThreadStartRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_RunnableCanvasSingleThreadStartRunnable_1($demoCanvas is copy) {
        self.jinit_GameRunnable_0();
        self.initFields_RunnableCanvasSingleThreadStartRunnable();
        $!jf_runnableCanvas = $demoCanvas;
        self;
    }
    method run_0() {
        {
            $!jf_runnableCanvas.run_0();
            CATCH { default {
                my $jcaughtN76031 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76031, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76031;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN76031);
                }
            } }
        }
    }
    method processLoopSleep_0() {
        $!jf_runnableCanvas.processLoopSleep_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable', org::allbinary::game::displayable::canvas::RunnableCanvasSingleThreadStartRunnable);

