# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionGestureToMotionGestureActionAssociation;

class org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_motionGestureAction is rw = Any;

    submethod TWEAK() { $jci_MotionGestureToMotionGestureActionAssociation or org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureToMotionGestureActionAssociation;
        $jci_MotionGestureToMotionGestureActionAssociation = True;
    }

    method initFields_MotionGestureToMotionGestureActionAssociation() {
        self;
    }
    method jinit_MotionGestureToMotionGestureActionAssociation_2($list is copy, $commandAction is copy) {
        self.jinit_Object_0();
        self.initFields_MotionGestureToMotionGestureActionAssociation();
        $!jf_list = $list;
        $!jf_motionGestureAction = $commandAction;
        self;
    }
    method getMotionGesture_0() {
        return $!jf_list;
    }
    method setMotionGestures_1($list is copy) {
        $!jf_list = $list;
    }
    method getCommandAction_0() {
        return $!jf_motionGestureAction;
    }
    method setMotionGestureAction_1($commandAction is copy) {
        $!jf_motionGestureAction = $commandAction;
    }
    method isMotionGestureArrayEquals_1($aList is copy) {
        my $size = $aList.size_0();
        if (($!jf_list.size_0() != $size)) {
            return False;
        }
        {
            my $i = JR.i32($size - 1);
            loop (; ($i >= 0); JR.inc('INT', $i, -1)) {
            if ((!JR.same($aList.jf_objectArray[$i], $!jf_list.jf_objectArray[$i]))) {
                return False;
            }
        }
        }
        return True;
    }
}


JR.register('org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation', org::allbinary::input::motion::gesture::MotionGestureToMotionGestureActionAssociation);

