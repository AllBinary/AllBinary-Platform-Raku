# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_MotionGestureEvent;
my $jsf_MotionGestureEvent__PREVIOUS = ' Previous: ';
my $jsf_MotionGestureEvent__HASHCODE = ' hashcode: ';

class org::allbinary::input::motion::gesture::observer::MotionGestureEvent is org::allbinary::logic::util::event::AllBinaryEventObject {
    has $.jf_motionGesture is rw = Any;
    has $.jf_id is rw = 0;
    has $.jf_previousPoint is rw = Any;
    has $.jf_currentPoint is rw = Any;
    has $.jf_commonLabels is rw = Any;

    submethod TWEAK() { $jci_MotionGestureEvent or org::allbinary::input::motion::gesture::observer::MotionGestureEvent.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureEvent;
        $jci_MotionGestureEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }
    method jsget_PREVIOUS() is rw { $jci_MotionGestureEvent or org::allbinary::input::motion::gesture::observer::MotionGestureEvent.jclinit; $jsf_MotionGestureEvent__PREVIOUS }
    method jsget_HASHCODE() is rw { $jci_MotionGestureEvent or org::allbinary::input::motion::gesture::observer::MotionGestureEvent.jclinit; $jsf_MotionGestureEvent__HASHCODE }

    method initFields_MotionGestureEvent() {
        $!jf_motionGesture = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION;
        $!jf_previousPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_currentPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        self;
    }
    method jinit_MotionGestureEvent_3($source is copy, $id is copy, $motionGesture is copy) {
        self.jinit_AllBinaryEventObject_1($source);
        self.initFields_MotionGestureEvent();
        $!jf_id = $id;
        self.setMotionGesture_1($motionGesture);
        self;
    }
    method getMotionGesture_0() {
        return $!jf_motionGesture;
    }
    method setMotionGesture_1($motionGesture is copy) {
        $!jf_motionGesture = $motionGesture;
    }
    method getPreviousPoint_0() {
        return $!jf_previousPoint;
    }
    method setPreviousPoint_1($previousPoint is copy) {
        $!jf_previousPoint = $previousPoint;
    }
    method getCurrentPoint_0() {
        return $!jf_currentPoint;
    }
    method setCurrentPoint_1($currentPoint is copy) {
        $!jf_currentPoint = $currentPoint;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1($stringUtil.toString_1($!jf_motionGesture));
        $stringBuffer.append_1($!jf_commonLabels.jf_CURRENT);
        $stringBuffer.append_1($stringUtil.toString_1($!jf_currentPoint));
        $stringBuffer.append_1($jsf_MotionGestureEvent__PREVIOUS);
        $stringBuffer.append_1($stringUtil.toString_1($!jf_previousPoint));
        $stringBuffer.append_1($jsf_MotionGestureEvent__HASHCODE);
        $stringBuffer.appendint_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self));
        return $stringBuffer.toString_0();
    }
    method getId_0() {
        return $!jf_id;
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::MotionGestureEvent', org::allbinary::input::motion::gesture::observer::MotionGestureEvent);

