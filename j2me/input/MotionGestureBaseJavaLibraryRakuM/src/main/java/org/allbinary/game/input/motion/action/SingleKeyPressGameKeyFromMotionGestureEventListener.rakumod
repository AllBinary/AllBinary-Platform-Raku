# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEventListener;
my $jci_SingleKeyPressGameKeyFromMotionGestureEventListener;

class org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener is org::allbinary::game::input::CompleteMotionGestureInputEventListener {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SingleKeyPressGameKeyFromMotionGestureEventListener or org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener.jclinit; }

    method jclinit() {
        return if $jci_SingleKeyPressGameKeyFromMotionGestureEventListener;
        $jci_SingleKeyPressGameKeyFromMotionGestureEventListener = True;
        org::allbinary::game::input::CompleteMotionGestureInputEventListener.jclinit;
    }

    method initFields_SingleKeyPressGameKeyFromMotionGestureEventListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0() {
        self.jinit_CompleteMotionGestureInputEventListener_0();
        self.initFields_SingleKeyPressGameKeyFromMotionGestureEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent is copy) {
        {
            my $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            my $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0();
            JR.c('org::allbinary::game::input::event::PressGameKeyEventHandler').getInstance_0().fireEvent_1($gameKeyEvent);
            CATCH { default {
                my $jcaughtN68847 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68847, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68847;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'onCompleteMotionGestureInputEvent', $e);
                } else {
                    JR.throw($jcaughtN68847);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener', org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener);

