# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::MotionEventProcessor;
my $jci_TrackballGameInputMotionEventProcessor;
my $jsf_TrackballGameInputMotionEventProcessor__PROCESSOR = Any;

class org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor is org::allbinary::android::input::motion::MotionEventProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_listener is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TrackballGameInputMotionEventProcessor or org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor.jclinit; }

    method jclinit() {
        return if $jci_TrackballGameInputMotionEventProcessor;
        $jci_TrackballGameInputMotionEventProcessor = True;
        org::allbinary::android::input::motion::MotionEventProcessor.jclinit;
        $jsf_TrackballGameInputMotionEventProcessor__PROCESSOR = JR.c('org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor').new.jinit_TrackballGameInputMotionEventProcessor_0();
    }
    method jsget_PROCESSOR() is rw { $jci_TrackballGameInputMotionEventProcessor or org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor.jclinit; $jsf_TrackballGameInputMotionEventProcessor__PROCESSOR }

    method initFields_TrackballGameInputMotionEventProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_listener = JR.c('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener').new.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TrackballGameInputMotionEventProcessor or org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor.jclinit;
        return $jsf_TrackballGameInputMotionEventProcessor__PROCESSOR;
    }
    method jinit_TrackballGameInputMotionEventProcessor_0() {
        self.jinit_MotionEventProcessor_0();
        self.initFields_TrackballGameInputMotionEventProcessor();
        self;
    }
    method process_1($motionEvent is copy) {
        {
            my $x = $motionEvent.getX_0();
            my $y = $motionEvent.getY_0();
            if (($x < 0.0e0)) {
                $!jf_listener.onCompleteMotionGestureInputEvent_1(JR.c('org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction').getInstance_0());
            } elsif (($x > 0.0e0)) {
                $!jf_listener.onCompleteMotionGestureInputEvent_1(JR.c('org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction').getInstance_0());
            }
            if (($y < 0.0e0)) {
                $!jf_listener.onCompleteMotionGestureInputEvent_1(JR.c('org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction').getInstance_0());
            } elsif (($y > 0.0e0)) {
                $!jf_listener.onCompleteMotionGestureInputEvent_1(JR.c('org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction').getInstance_0());
            }
            CATCH { default {
                my $jcaughtN68671 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68671, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68671;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN68671);
                }
            } }
        }
    }
}


JR.register('org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor', org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor);

