# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::gesture::observer::MotionGestureEventListener;
my $jci_ReleaseControlledMotionGestureListener;

class org::allbinary::input::motion::gesture::observer::ReleaseControlledMotionGestureListener is java::lang::Object does org::allbinary::input::motion::gesture::observer::MotionGestureEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_currentMotionGesture is rw = Any;
    has $.jf_isMouseGestureOccurring is rw = False;
    has $.jf_motionGestureCollection is rw = Any;
    has $.jf_signed is rw = Any;

    submethod TWEAK() { $jci_ReleaseControlledMotionGestureListener or org::allbinary::input::motion::gesture::observer::ReleaseControlledMotionGestureListener.jclinit; }

    method jclinit() {
        return if $jci_ReleaseControlledMotionGestureListener;
        $jci_ReleaseControlledMotionGestureListener = True;
    }

    method initFields_ReleaseControlledMotionGestureListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_currentMotionGesture = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION;
        $!jf_isMouseGestureOccurring = False;
        $!jf_motionGestureCollection = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_ReleaseControlledMotionGestureListener_1($signed is copy) {
        self.jinit_Object_0();
        self.initFields_ReleaseControlledMotionGestureListener();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_signed = $signed;
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_commonStrings.jf_NOT_IMPLEMENTED, self);
    }
    method onUpMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onDownMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onLeftMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onRightMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onDiagonalDownRightMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onDiagonalDownLeftMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onDiagonalUpRightMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onDiagonalUpLeftMotionGestureEvent_1($ev is copy) {
        self.onMotionGestureEvent_1($ev);
    }
    method onPressedMotionGestureEvent_1($ev is copy) {
        $!jf_isMouseGestureOccurring = True;
        $!jf_currentMotionGesture = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION;
        self.onMotionGestureEvent_1($ev);
    }
    method onScrolledMotionGestureEvent_1($motionGestureEvent is copy) {
    }
    method released_1($ev is copy) {
        {
            if (($!jf_isMouseGestureOccurring == False)) {
                return;
            }
            $!jf_isMouseGestureOccurring = False;
            $!jf_signed.onMotionGestureCompleted_1($!jf_motionGestureCollection);
            $!jf_motionGestureCollection.clear_0();
            CATCH { default {
                my $jcaughtN69989 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69989, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69989;
            $!jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_commonStrings.jf_EXCEPTION_LABEL).append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($ev.getMotionGesture_0())).toString_0(), self, 'release', $e);
                } else {
                    JR.throw($jcaughtN69989);
                }
            } }
        }
    }
    method onMotionGestureEvent_1($ev is copy) {
        if (($!jf_isMouseGestureOccurring == False)) {
            return;
        }
        my $motionGestureInput = $ev.getMotionGesture_0();
        if ((JR.same($motionGestureInput, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_PRESSED))) {
            self.onPressedMotionGestureEvent_1($ev);
        } elsif ((JR.same($motionGestureInput, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RELEASED))) {
            self.released_1($ev);
        } else {
            if ((!JR.same($!jf_currentMotionGesture, $motionGestureInput))) {
                $!jf_currentMotionGesture = $motionGestureInput;
                $!jf_motionGestureCollection.add_1($ev.getMotionGesture_0());
            }
        }
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::ReleaseControlledMotionGestureListener', org::allbinary::input::motion::gesture::observer::ReleaseControlledMotionGestureListener);

