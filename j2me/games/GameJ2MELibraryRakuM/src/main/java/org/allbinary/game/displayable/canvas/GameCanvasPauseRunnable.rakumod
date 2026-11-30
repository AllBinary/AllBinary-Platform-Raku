# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_GameCanvasPauseRunnable;

class org::allbinary::game::displayable::canvas::GameCanvasPauseRunnable is org::allbinary::game::displayable::canvas::GameRunnable {
    has $.jf_logUtil is rw = Any;
    has $.jf_allBinaryGameCanvas is rw = Any;

    submethod TWEAK() { $jci_GameCanvasPauseRunnable or org::allbinary::game::displayable::canvas::GameCanvasPauseRunnable.jclinit; }

    method jclinit() {
        return if $jci_GameCanvasPauseRunnable;
        $jci_GameCanvasPauseRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
    }

    method initFields_GameCanvasPauseRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GameCanvasPauseRunnable_1($allBinaryGameCanvas is copy) {
        self.jinit_GameRunnable_0();
        self.initFields_GameCanvasPauseRunnable();
        $!jf_allBinaryGameCanvas = $allBinaryGameCanvas;
        self;
    }
    method run_0() {
    }
    method processLoopSleep_0() {
        {
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            my $isOpenGL = $features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL);
            if ($isOpenGL) {
                $!jf_allBinaryGameCanvas.processSleep_0();
            }
            CATCH { default {
                my $jcaughtN81820 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81820, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81820;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN81820);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasPauseRunnable', org::allbinary::game::displayable::canvas::GameCanvasPauseRunnable);

