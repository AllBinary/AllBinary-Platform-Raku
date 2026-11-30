# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionGestureConfiguration;

class org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration is java::lang::Object {
    has $.jf_diagonalMotionGestureAllowed is rw = False;
    has $.jf_diagonalTolerance is rw = 0;
    has $.jf_minimumMotionGesture is rw = 0;
    has $.jf_button is rw = Any;
    has $.jf_color is rw = Any;
    has $.jf_executingActions is rw = False;
    has $.jf_mouseButtonMask is rw = 0;
    has $.jf_activeCommands is rw = Any;

    submethod TWEAK() { $jci_MotionGestureConfiguration or org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureConfiguration;
        $jci_MotionGestureConfiguration = True;
    }

    method initFields_MotionGestureConfiguration() {
        $!jf_diagonalMotionGestureAllowed = True;
        $!jf_diagonalTolerance = 7;
        $!jf_minimumMotionGesture = 9;
        $!jf_button = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_color = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLUE;
        $!jf_executingActions = True;
        $!jf_mouseButtonMask = 0;
        $!jf_activeCommands = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_MotionGestureConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_MotionGestureConfiguration();
        self;
    }
    method addMotionGestureAction_2($list is copy, $commandAction is copy) {
        $!jf_activeCommands.add_1(JR.c('org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation').new.jinit_MotionGestureToMotionGestureActionAssociation_2($list, $commandAction));
    }
    method clearMotionGestureAction_0() {
        $!jf_activeCommands.clear_0();
    }
    method getAssociateCommandActionsList_0() {
        return $!jf_activeCommands;
    }
    method isDiagonalMotionGestureAllowed_0() {
        return $!jf_diagonalMotionGestureAllowed;
    }
    method isExecutingActionsAllowed_0() {
        return $!jf_executingActions;
    }
    method setExecutingActionsAllowed_1($executingActionAllowed is copy) {
        $!jf_executingActions = $executingActionAllowed;
    }
    method setDiagonalMotionGestureAllowed_1($diagonalMotionGestureAllowed is copy) {
        $!jf_diagonalMotionGestureAllowed = $diagonalMotionGestureAllowed;
    }
    method getDiagonalTolerance_0() {
        return $!jf_diagonalTolerance;
    }
    method setDiagonalTolerance_1($diagonalTolerance is copy) {
        $!jf_diagonalTolerance = $diagonalTolerance;
    }
    method getMinimumMotionGesture_0() {
        return $!jf_minimumMotionGesture;
    }
    method setMinimumMotionGesture_1($minimumMotionGesture is copy) {
        $!jf_minimumMotionGesture = $minimumMotionGesture;
    }
    method getButton_0() {
        return $!jf_button;
    }
    method setButton_1($button is copy) {
        $!jf_button = $button;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method setColor_1($color is copy) {
        $!jf_color = $color;
    }
    method getMouseButtonMask_0() {
        return $!jf_mouseButtonMask;
    }
    method setMouseButtonMask_1($mouseButtonMask is copy) {
        $!jf_mouseButtonMask = $mouseButtonMask;
    }
}


JR.register('org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration', org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration);

