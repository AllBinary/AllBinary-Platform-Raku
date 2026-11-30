# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PlayerGameInput;
need org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener;
my $jci_BasicMenuInputProcessor;

class org::allbinary::game::displayable::canvas::BasicMenuInputProcessor is org::allbinary::game::input::PlayerGameInput does org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener {
    has $.jf_motionGestureEventList is rw = Any;
    has $.jf_canvas is rw = Any;

    submethod TWEAK() { $jci_BasicMenuInputProcessor or org::allbinary::game::displayable::canvas::BasicMenuInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_BasicMenuInputProcessor;
        $jci_BasicMenuInputProcessor = True;
        org::allbinary::game::input::PlayerGameInput.jclinit;
    }

    method initFields_BasicMenuInputProcessor() {
        $!jf_motionGestureEventList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_canvas = JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS;
        self;
    }
    method jinit_BasicMenuInputProcessor_3($gameKeyEventList is copy, $playerInputId is copy, $gameCanvas is copy) {
        self.jinit_PlayerGameInput_3($gameKeyEventList, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0(), $playerInputId);
        self.initFields_BasicMenuInputProcessor();
        $!jf_canvas = $gameCanvas;
        self;
    }
    method onMotionGestureEvent_1($motionGestureEvent is copy) {
        $!jf_motionGestureEventList.add_1($motionGestureEvent);
    }
    method onScrolledMotionGestureEvent_1($motionGestureEvent is copy) {
    }
    method setCanvas_1($canvas is copy) {
        $!jf_canvas = $canvas;
    }
    method getCanvas_0() {
        return $!jf_canvas;
    }
    method processInputList_0() {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::game::displayable::canvas::BasicMenuInputProcessor', org::allbinary::game::displayable::canvas::BasicMenuInputProcessor);

