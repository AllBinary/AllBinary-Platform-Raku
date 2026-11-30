# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_GameFrameRunnable;

class org::allbinary::game::displayable::canvas::GameFrameRunnable is org::allbinary::game::displayable::canvas::GameRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameTickDisplayInfoSingleton is rw = Any;
    has $.jf_allBinaryGameCanvas is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_GameFrameRunnable or org::allbinary::game::displayable::canvas::GameFrameRunnable.jclinit; }

    method jclinit() {
        return if $jci_GameFrameRunnable;
        $jci_GameFrameRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
    }

    method initFields_GameFrameRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameTickDisplayInfoSingleton = JR.c('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_GameFrameRunnable_1($allBinaryGameCanvas is copy) {
        self.jinit_GameRunnable_0();
        self.initFields_GameFrameRunnable();
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
        self;
    }
    method run_0() {
        {
            my $allBinaryGameCanvas = $!jf_allBinaryGameCanvas;
            $allBinaryGameCanvas.getLoopTimeHelperP_0().setStartTime_1($!jf_gameTickTimeDelayHelper.setStartTime_0());
            $!jf_gameTickDisplayInfoSingleton.update_0();
            $allBinaryGameCanvas.processGame_0();
            if (((!$allBinaryGameCanvas.isRunning_0()) || $allBinaryGameCanvas.isPaused_0())) {
                $allBinaryGameCanvas.notifyDonePainting_0();
            }
            CATCH { default {
                my $jcaughtN81701 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81701, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81701;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN81701);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameFrameRunnable', org::allbinary::game::displayable::canvas::GameFrameRunnable);

