# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::DemoGameBehavior;
my $jci_BaseGameBehavior;
my $jsf_BaseGameBehavior__instanceC = Any;

class org::allbinary::game::displayable::canvas::BaseGameBehavior is org::allbinary::game::displayable::canvas::DemoGameBehavior {

    submethod TWEAK() { $jci_BaseGameBehavior or org::allbinary::game::displayable::canvas::BaseGameBehavior.jclinit; }

    method jclinit() {
        return if $jci_BaseGameBehavior;
        $jci_BaseGameBehavior = True;
        org::allbinary::game::displayable::canvas::DemoGameBehavior.jclinit;
        $jsf_BaseGameBehavior__instanceC = JR.c('org::allbinary::game::displayable::canvas::BaseGameBehavior').new.jinit_BaseGameBehavior_0();
    }
    method jsget_instanceC() is rw { $jci_BaseGameBehavior or org::allbinary::game::displayable::canvas::BaseGameBehavior.jclinit; $jsf_BaseGameBehavior__instanceC }

    method initFields_BaseGameBehavior() {
        self;
    }

    method jinit_BaseGameBehavior_0() {
        self.jinit_DemoGameBehavior_0();
        self.initFields_BaseGameBehavior();
        self;
    }
    method getInstance_0() {
        $jci_BaseGameBehavior or org::allbinary::game::displayable::canvas::BaseGameBehavior.jclinit;
        return $jsf_BaseGameBehavior__instanceC;
    }
    method init_0() {
        my $gameAdState = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0().getCurrentInstance_0();
        $gameAdState.playingAdState_0();
    }
    method pause_1($allBinaryGameCanvas is copy) {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ($features.isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AS_GAME_THREAD)) {
            my $currentDisplayableFactory = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0();
            $currentDisplayableFactory.setRunnable_1($allBinaryGameCanvas.jf_gamePauseRunnable);
        }
    }
    method unPause_1($allBinaryGameCanvas is copy) {
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isDefault_1(JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0().jf_OPENGL_AS_GAME_THREAD)) {
            my $currentDisplayableFactory = JR.c('org::allbinary::graphics::opengles::CurrentDisplayableFactory').getInstance_0();
            $currentDisplayableFactory.setRunnable_1($allBinaryGameCanvas.jf_gameRunnable);
            $currentDisplayableFactory.setDisplayable_1($allBinaryGameCanvas);
        }
    }
    method updateTouch_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.updateTouch2_0();
    }
    method updateScreenButtonPaintable_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.updateScreenButtonPaintable2_0();
    }
    method setGameState_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.updateGameState_0();
    }
    method removeAllGameKeyInputListeners_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.removeAllGameKeyInputListeners2_0();
    }
    method updateEndGameProcessor_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.updateEndGameProcessor2_0();
    }
    method buildGame_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.buildGame2_0();
    }
    method run_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.run2_0();
    }
    method setHighScore_6($abeClientInformation is copy, $allBinaryGameCanvas is copy, $name is copy, $score is copy, $autoSubmit is copy, $isLast is copy) {
        $allBinaryGameCanvas.setHighScore2_5($abeClientInformation, $name, $score, $autoSubmit, $isLast);
    }
}


JR.register('org::allbinary::game::displayable::canvas::BaseGameBehavior', org::allbinary::game::displayable::canvas::BaseGameBehavior);

