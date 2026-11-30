# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_GameCanvasRunnable;

class org::allbinary::game::displayable::canvas::GameCanvasRunnable is org::allbinary::game::displayable::canvas::GameRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameTickDisplayInfoSingleton is rw = Any;
    has $.jf_allBinaryGameCanvas is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_GameCanvasRunnable or org::allbinary::game::displayable::canvas::GameCanvasRunnable.jclinit; }

    method jclinit() {
        return if $jci_GameCanvasRunnable;
        $jci_GameCanvasRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
    }

    method initFields_GameCanvasRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameTickDisplayInfoSingleton = JR.c('org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton').getInstance_0();
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_GameCanvasRunnable_1($allBinaryGameCanvas is copy) {
        self.jinit_GameRunnable_0();
        self.initFields_GameCanvasRunnable();
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
        self;
    }
    method run_0() {
        {
            $!jf_allBinaryGameCanvas.getLoopTimeHelperP_0().setStartTime_1($!jf_gameTickTimeDelayHelper.setStartTime_0());
            $!jf_gameTickDisplayInfoSingleton.update_0();
            $!jf_allBinaryGameCanvas.processGame_0();
            CATCH { default {
                my $jcaughtN81664 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81664, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81664;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN81664);
                }
            } }
        }
    }
    method processLoopSleep_0() {
        $!jf_allBinaryGameCanvas.processLoopSleep_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasRunnable', org::allbinary::game::displayable::canvas::GameCanvasRunnable);

