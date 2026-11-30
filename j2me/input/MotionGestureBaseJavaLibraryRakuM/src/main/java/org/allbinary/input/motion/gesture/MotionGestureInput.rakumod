# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::Input;
my $jci_MotionGestureInput;

class org::allbinary::input::motion::gesture::MotionGestureInput is org::allbinary::game::input::Input {

    submethod TWEAK() { $jci_MotionGestureInput or org::allbinary::input::motion::gesture::MotionGestureInput.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureInput;
        $jci_MotionGestureInput = True;
        org::allbinary::game::input::Input.jclinit;
    }

    method initFields_MotionGestureInput() {
        self;
    }
    method jinit_MotionGestureInput_2($id is copy, $name is copy) {
        self.jinit_Input_2($id, $name);
        self.initFields_MotionGestureInput();
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        $inputFactory.add_2(self.getId_0(), self);
        self;
    }
}


JR.register('org::allbinary::input::motion::gesture::MotionGestureInput', org::allbinary::input::motion::gesture::MotionGestureInput);

