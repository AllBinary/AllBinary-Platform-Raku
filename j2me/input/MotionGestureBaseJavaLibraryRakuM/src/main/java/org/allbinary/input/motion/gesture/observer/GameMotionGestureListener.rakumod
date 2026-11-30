# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::gesture::observer::MotionGestureEventListener;
my $jci_GameMotionGestureListener;

class org::allbinary::input::motion::gesture::observer::GameMotionGestureListener is java::lang::Object does org::allbinary::input::motion::gesture::observer::MotionGestureEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_motionGestureCollection is rw = Any;
    has $.jf_touchGestureCollection is rw = Any;
    has $.jf_signed is rw = Any;

    submethod TWEAK() { $jci_GameMotionGestureListener or org::allbinary::input::motion::gesture::observer::GameMotionGestureListener.jclinit; }

    method jclinit() {
        return if $jci_GameMotionGestureListener;
        $jci_GameMotionGestureListener = True;
    }

    method initFields_GameMotionGestureListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_motionGestureCollection = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_touchGestureCollection = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_GameMotionGestureListener_1($signed is copy) {
        self.jinit_Object_0();
        self.initFields_GameMotionGestureListener();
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
        $!jf_touchGestureCollection.add_1($ev.getMotionGesture_0());
    }
    method released_1($ev is copy) {
        {
            $!jf_touchGestureCollection.add_1($ev.getMotionGesture_0());
            $!jf_signed.onMotionGestureCompleted_1($!jf_touchGestureCollection);
            $!jf_touchGestureCollection.clear_0();
            CATCH { default {
                my $jcaughtN69838 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69838, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69838;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_commonStrings.jf_EXCEPTION_LABEL);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($ev.getMotionGesture_0()));
            $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'release', $e);
                } else {
                    JR.throw($jcaughtN69838);
                }
            } }
        }
    }
    method onScrolledMotionGestureEvent_1($motionGestureEvent is copy) {
    }
    method onMotionGestureEvent_1($ev is copy) {
        {
            my $motionGestureInput = $ev.getMotionGesture_0();
            if ((JR.same($motionGestureInput, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_PRESSED))) {
                self.onPressedMotionGestureEvent_1($ev);
            } elsif ((JR.same($motionGestureInput, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RELEASED))) {
                self.released_1($ev);
            } else {
                $!jf_motionGestureCollection.add_1($motionGestureInput);
                $!jf_signed.onMotionGestureCompleted_1($!jf_motionGestureCollection);
                $!jf_motionGestureCollection.clear_0();
                $!jf_touchGestureCollection.clear_0();
            }
            CATCH { default {
                my $jcaughtN70305 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70305, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70305;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($!jf_commonStrings.jf_EXCEPTION_LABEL);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($ev.getMotionGesture_0()));
            $!jf_logUtil.put_4($stringBuffer.toString_0(), self, 'onMotionGestureEvent', $e);
                } else {
                    JR.throw($jcaughtN70305);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::GameMotionGestureListener', org::allbinary::input::motion::gesture::observer::GameMotionGestureListener);

