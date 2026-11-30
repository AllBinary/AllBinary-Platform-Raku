# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseMenuBehavior;
my $jsf_BaseMenuBehavior__instance = Any;

class org::allbinary::game::displayable::canvas::BaseMenuBehavior is java::lang::Object {

    submethod TWEAK() { $jci_BaseMenuBehavior or org::allbinary::game::displayable::canvas::BaseMenuBehavior.jclinit; }

    method jclinit() {
        return if $jci_BaseMenuBehavior;
        $jci_BaseMenuBehavior = True;
        $jsf_BaseMenuBehavior__instance = JR.c('org::allbinary::game::displayable::canvas::BaseMenuBehavior').new.jinit_BaseMenuBehavior_0();
    }
    method jsget_instance() is rw { $jci_BaseMenuBehavior or org::allbinary::game::displayable::canvas::BaseMenuBehavior.jclinit; $jsf_BaseMenuBehavior__instance }

    method initFields_BaseMenuBehavior() {
        self;
    }

    method jinit_BaseMenuBehavior_0() {
        self.jinit_Object_0();
        self.initFields_BaseMenuBehavior();
        self;
    }
    method getInstance_0() {
        $jci_BaseMenuBehavior or org::allbinary::game::displayable::canvas::BaseMenuBehavior.jclinit;
        return $jsf_BaseMenuBehavior__instance;
    }
    method onDisplayChangeEvent_2($allBinaryGameCanvas is copy, $displayChangeEvent is copy) {
    }
    method initSpecialPaint_1($allBinaryGameCanvas is copy) {
        $allBinaryGameCanvas.setNonBotPaintableP_1(JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0());
    }
    method initMenu_1($allBinaryGameCanvas is copy) {
    }
    method updateMenu_1($allBinaryGameCanvas is copy) {
    }
    method popupMenu_1($allBinaryGameCanvas is copy) {
    }
    method closeMenu_1($allBinaryGameCanvas is copy) {
    }
}


JR.register('org::allbinary::game::displayable::canvas::BaseMenuBehavior', org::allbinary::game::displayable::canvas::BaseMenuBehavior);

