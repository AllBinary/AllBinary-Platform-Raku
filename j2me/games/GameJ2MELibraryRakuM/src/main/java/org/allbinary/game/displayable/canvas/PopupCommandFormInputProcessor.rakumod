# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::CommandFormInputProcessor;
my $jci_PopupCommandFormInputProcessor;

class org::allbinary::game::displayable::canvas::PopupCommandFormInputProcessor is org::allbinary::game::displayable::canvas::CommandFormInputProcessor {

    submethod TWEAK() { $jci_PopupCommandFormInputProcessor or org::allbinary::game::displayable::canvas::PopupCommandFormInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_PopupCommandFormInputProcessor;
        $jci_PopupCommandFormInputProcessor = True;
        org::allbinary::game::displayable::canvas::CommandFormInputProcessor.jclinit;
    }

    method initFields_PopupCommandFormInputProcessor() {
        self;
    }
    method jinit_PopupCommandFormInputProcessor_5($gameKeyEventList is copy, $playerInputId is copy, $gameCanvas is copy, $form is copy, $popupMenuInputProcessor is copy) {
        self.jinit_CommandFormInputProcessor_4($gameKeyEventList, $playerInputId, $gameCanvas, $form);
        self.initFields_PopupCommandFormInputProcessor();
        self;
    }
    method processInput_1($key is copy) {
        return self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::processInput_1($key);
    }
    method processMotionInput_1($motionGestureEvent is copy) {
        self.org::allbinary::game::displayable::canvas::CommandFormInputProcessor::processMotionInput_1($motionGestureEvent);
    }
}


JR.register('org::allbinary::game::displayable::canvas::PopupCommandFormInputProcessor', org::allbinary::game::displayable::canvas::PopupCommandFormInputProcessor);

