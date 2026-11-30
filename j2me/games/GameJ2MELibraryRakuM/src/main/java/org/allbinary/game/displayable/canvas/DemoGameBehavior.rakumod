# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoGameBehavior;
my $jsf_DemoGameBehavior__instance = Any;

class org::allbinary::game::displayable::canvas::DemoGameBehavior is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DemoGameBehavior or org::allbinary::game::displayable::canvas::DemoGameBehavior.jclinit; }

    method jclinit() {
        return if $jci_DemoGameBehavior;
        $jci_DemoGameBehavior = True;
        $jsf_DemoGameBehavior__instance = JR.c('org::allbinary::game::displayable::canvas::DemoGameBehavior').new.jinit_DemoGameBehavior_0();
    }
    method jsget_instance() is rw { $jci_DemoGameBehavior or org::allbinary::game::displayable::canvas::DemoGameBehavior.jclinit; $jsf_DemoGameBehavior__instance }

    method initFields_DemoGameBehavior() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_DemoGameBehavior_0() {
        self.jinit_Object_0();
        self.initFields_DemoGameBehavior();
        self;
    }
    method getInstance_0() {
        $jci_DemoGameBehavior or org::allbinary::game::displayable::canvas::DemoGameBehavior.jclinit;
        return $jsf_DemoGameBehavior__instance;
    }
    method init_0() {
    }
    method pause_1($allBinaryGameCanvas is copy) {
    }
    method unPause_1($allBinaryGameCanvas is copy) {
    }
    method updateTouch_1($allBinaryGameCanvas is copy) {
    }
    method updateScreenButtonPaintable_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.setTouchPaintableP_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
    }
    method setGameState_1($allBinaryGameCanvas is copy) {
    }
    method removeAllGameKeyInputListeners_1($allBinaryGameCanvas is copy) {
    }
    method updateEndGameProcessor_1($allBinaryGameCanvas is copy) {
    }
    method buildGame_1($allBinaryGameCanvas is copy) {
    }
    method run_1($allBinaryGameCanvas is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_BOT.toString_0(), self, $commonStrings.jf_RUN);
    }
    method setHighScore_6($abeClientInformation is copy, $allBinaryGameCanvas is copy, $name is copy, $score is copy, $autoSubmit is copy, $isLast is copy) {
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoGameBehavior', org::allbinary::game::displayable::canvas::DemoGameBehavior);

