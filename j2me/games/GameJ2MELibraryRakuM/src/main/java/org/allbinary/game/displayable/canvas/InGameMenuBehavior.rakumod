# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::BaseMenuBehavior;
my $jci_InGameMenuBehavior;
my $jsf_InGameMenuBehavior__instanceC = Any;

class org::allbinary::game::displayable::canvas::InGameMenuBehavior is org::allbinary::game::displayable::canvas::BaseMenuBehavior {

    submethod TWEAK() { $jci_InGameMenuBehavior or org::allbinary::game::displayable::canvas::InGameMenuBehavior.jclinit; }

    method jclinit() {
        return if $jci_InGameMenuBehavior;
        $jci_InGameMenuBehavior = True;
        org::allbinary::game::displayable::canvas::BaseMenuBehavior.jclinit;
        $jsf_InGameMenuBehavior__instanceC = JR.c('org::allbinary::game::displayable::canvas::InGameMenuBehavior').new.jinit_InGameMenuBehavior_0();
    }
    method jsget_instanceC() is rw { $jci_InGameMenuBehavior or org::allbinary::game::displayable::canvas::InGameMenuBehavior.jclinit; $jsf_InGameMenuBehavior__instanceC }

    method initFields_InGameMenuBehavior() {
        self;
    }

    method jinit_InGameMenuBehavior_0() {
        self.jinit_BaseMenuBehavior_0();
        self.initFields_InGameMenuBehavior();
        self;
    }
    method getInstance_0() {
        $jci_InGameMenuBehavior or org::allbinary::game::displayable::canvas::InGameMenuBehavior.jclinit;
        return $jsf_InGameMenuBehavior__instanceC;
    }
    method onDisplayChangeEvent_2($allBinaryGameCanvas is copy, $displayChangeEvent is copy) {
        $allBinaryGameCanvas.updateMenuFromEvent_1($displayChangeEvent);
    }
    method initSpecialPaint_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.setNonBotPaintableP_1(JR.c('org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable').new.jinit_GameCanvasNonBotPaintable_1($allBinaryGameCanvas));
    }
    method initMenu_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.initMenu2_0();
    }
    method updateMenu_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.initMenu2_0();
    }
    method popupMenu_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.popupMenu2_0();
    }
    method closeMenu_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.closeMenu2_0();
    }
}


JR.register('org::allbinary::game::displayable::canvas::InGameMenuBehavior', org::allbinary::game::displayable::canvas::InGameMenuBehavior);

