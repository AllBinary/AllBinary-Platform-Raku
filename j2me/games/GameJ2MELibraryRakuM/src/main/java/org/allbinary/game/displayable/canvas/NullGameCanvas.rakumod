# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::AllBinaryGameCanvas;
my $jci_NullGameCanvas;
my $jsf_NullGameCanvas__instance = Any;
my $jsf_NullGameCanvas__NO_GAME = 'No Background Game';
my $jsf_NullGameCanvas__TYPE = 1;

class org::allbinary::game::displayable::canvas::NullGameCanvas is org::allbinary::game::displayable::canvas::AllBinaryGameCanvas {
    has $.jf_runningNull is rw = False;

    submethod TWEAK() { $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit; }

    method jclinit() {
        return if $jci_NullGameCanvas;
        $jci_NullGameCanvas = True;
        org::allbinary::game::displayable::canvas::AllBinaryGameCanvas.jclinit;
        $jsf_NullGameCanvas__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit; $jsf_NullGameCanvas__instance }
    method jsget_NO_GAME() is rw { $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit; $jsf_NullGameCanvas__NO_GAME }
    method jsget_TYPE() is rw { $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit; $jsf_NullGameCanvas__TYPE }

    method initFields_NullGameCanvas() {
        $!jf_runningNull = True;
        self;
    }
    method createNull_0() {
        $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit;
        {
            return JR.c('org::allbinary::game::displayable::canvas::NullGameCanvas').new.jinit_NullGameCanvas_1(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0());
            CATCH { default {
                my $jcaughtN83305 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83305, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83305;
            JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0().put_4(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_EXCEPTION, 'NullGameCanvas', JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_GET_INSTANCE, $e);
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN83305);
                }
            } }
        }
    }
    method getInstance_0() {
        $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit;
        if ((JR.same($jsf_NullGameCanvas__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_NullGameCanvas__instance = JR.c('org::allbinary::game::displayable::canvas::NullGameCanvas').createNull_0();
        }
        return $jsf_NullGameCanvas__instance;
    }
    method createCanvas_1($gameLayerManager is copy) {
        $jci_NullGameCanvas or org::allbinary::game::displayable::canvas::NullGameCanvas.jclinit;
        my $nullGameCanvas = JR.c('org::allbinary::game::displayable::canvas::NullGameCanvas').new.jinit_NullGameCanvas_1($gameLayerManager);
        $nullGameCanvas.setInitialized_1(True);
        $nullGameCanvas.setTitle_1($jsf_NullGameCanvas__NO_GAME);
        return $nullGameCanvas;
    }
    method jinit_NullGameCanvas_1($gameLayerManager is copy) {
        self.jinit_AllBinaryGameCanvas_5(JR.c('javax::microedition::lcdui::NullCommandListener').jsget_NULL_COMMAND_LISTENER, $gameLayerManager, JR.c('org::allbinary::game::score::NoHighScoresFactory').getInstance_0(), JR.c('org::allbinary::game::init::BasicBuildGameInitializerFactory').jsget_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, False);
        self.initFields_NullGameCanvas();
        self.org::allbinary::game::displayable::canvas::AllBinaryGameCanvas::setWait_1(1200);
        self;
    }
    method isGameOver_0() {
        return False;
    }
    method setRunning_1($running is copy) {
        $!jf_runningNull = $running;
    }
    method isRunning_0() {
        return $!jf_runningNull;
    }
    method pause_0() {
        self.setPaused_1(True);
    }
    method unPause_0() {
        self.setPaused_1(False);
    }
    method initCommands_1($cmdListener is copy) {
        self.removeAllCommands_0();
        self.setCommandListener_1($cmdListener);
    }
    method buildGameInit_1($isProgress is copy) {
    }
    method draw_1($graphics is copy) {
    }
    method run_0() {
        {
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
            self.jf_logUtil.putF_3(self.jf_commonStrings.jf_END_RUNNABLE, self, self.jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN84715 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84715, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84715;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN84715);
                }
            } }
        }
    }
    method getType_0() {
        return $jsf_NullGameCanvas__TYPE;
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullGameCanvas', org::allbinary::game::displayable::canvas::NullGameCanvas);

