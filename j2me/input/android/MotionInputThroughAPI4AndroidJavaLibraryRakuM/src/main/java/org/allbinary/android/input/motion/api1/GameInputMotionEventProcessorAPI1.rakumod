# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api1
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor;
my $jci_GameInputMotionEventProcessorAPI1;
my $jsf_GameInputMotionEventProcessorAPI1__instance = Any;

class org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1 is org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_motionRecognizer is rw = Any;

    submethod TWEAK() { $jci_GameInputMotionEventProcessorAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionEventProcessorAPI1;
        $jci_GameInputMotionEventProcessorAPI1 = True;
        org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor.jclinit;
        $jsf_GameInputMotionEventProcessorAPI1__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameInputMotionEventProcessorAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1.jclinit; $jsf_GameInputMotionEventProcessorAPI1__instance }

    method initFields_GameInputMotionEventProcessorAPI1() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_motionRecognizer = JR.c('org::allbinary::input::motion::AllMotionRecognizer').new.jinit_AllMotionRecognizer_0();
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionEventProcessorAPI1 or org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1.jclinit;
        if ((JR.same($jsf_GameInputMotionEventProcessorAPI1__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameInputMotionEventProcessorAPI1__instance = JR.c('org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1').new.jinit_GameInputMotionEventProcessorAPI1_0();
        }
        return $jsf_GameInputMotionEventProcessorAPI1__instance;
    }
    method jinit_GameInputMotionEventProcessorAPI1_0() {
        self.jinit_BaseGameInputMotionEventProcessor_0();
        self.initFields_GameInputMotionEventProcessorAPI1();
        self;
    }
    method process_1($motionEvent is copy) {
        {
            my $x = JR.d2i($motionEvent.getX_0());
            my $y = JR.d2i($motionEvent.getY_0());
            my $action = $motionEvent.getAction_0();
            if ((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_DOWN))) {
                $!jf_motionRecognizer.processStartMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
            } elsif (((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_UP)) || (JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_CANCEL)))) {
                $!jf_motionRecognizer.processEndMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
            } elsif ((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_MOVE))) {
                $!jf_motionRecognizer.processDraggedMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
            }
            CATCH { default {
                my $jcaughtN68502 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68502, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68502;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN68502);
                }
            } }
        }
    }
}


JR.register('org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1', org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1);

