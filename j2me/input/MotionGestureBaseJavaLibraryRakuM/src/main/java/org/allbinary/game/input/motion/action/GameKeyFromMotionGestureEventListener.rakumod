# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEventListener;
my $jci_GameKeyFromMotionGestureEventListener;

class org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener is org::allbinary::game::input::CompleteMotionGestureInputEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_previousGameKeyEvent is rw = Any;

    submethod TWEAK() { $jci_GameKeyFromMotionGestureEventListener or org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener.jclinit; }

    method jclinit() {
        return if $jci_GameKeyFromMotionGestureEventListener;
        $jci_GameKeyFromMotionGestureEventListener = True;
        org::allbinary::game::input::CompleteMotionGestureInputEventListener.jclinit;
    }

    method initFields_GameKeyFromMotionGestureEventListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_previousGameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        self;
    }

    method jinit_GameKeyFromMotionGestureEventListener_0() {
        self.jinit_CompleteMotionGestureInputEventListener_0();
        self.initFields_GameKeyFromMotionGestureEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent is copy) {
        {
            my $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            my $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0();
            if ((!JR.same($gameKeyEvent, $!jf_previousGameKeyEvent))) {
                if ((!JR.same($!jf_previousGameKeyEvent, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE))) {
                    JR.c('org::allbinary::game::input::event::UpGameKeyEventHandler').getInstance_0().fireEvent_1($!jf_previousGameKeyEvent);
                }
                $!jf_previousGameKeyEvent = $gameKeyEvent;
                if (((($gameKeyEvent).defined) && (!JR.same($gameKeyEvent, JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE)))) {
                    JR.c('org::allbinary::game::input::event::DownGameKeyEventHandler').getInstance_0().fireEvent_1($gameKeyEvent);
                }
            }
            CATCH { default {
                my $jcaughtN69228 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69228, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69228;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'onCompleteMotionGestureInputEvent', $e);
                } else {
                    JR.throw($jcaughtN69228);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener', org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener);

