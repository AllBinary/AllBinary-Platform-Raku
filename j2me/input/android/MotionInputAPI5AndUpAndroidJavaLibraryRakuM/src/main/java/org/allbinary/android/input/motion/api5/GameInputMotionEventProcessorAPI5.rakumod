# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor;
my $jci_GameInputMotionEventProcessorAPI5;
my $jsf_GameInputMotionEventProcessorAPI5__instance = Any;

class org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5 is org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor {
    has $.jf_logUtil is rw = Any;
    has $.jf_displayInfo is rw = Any;
    has $.jf_motionRecognizerArray is rw = Any;
    has $.jf_TOTAL_MINUS_ONE is rw = 0;

    submethod TWEAK() { $jci_GameInputMotionEventProcessorAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5.jclinit; }

    method jclinit() {
        return if $jci_GameInputMotionEventProcessorAPI5;
        $jci_GameInputMotionEventProcessorAPI5 = True;
        org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor.jclinit;
        $jsf_GameInputMotionEventProcessorAPI5__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameInputMotionEventProcessorAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5.jclinit; $jsf_GameInputMotionEventProcessorAPI5__instance }

    method initFields_GameInputMotionEventProcessorAPI5() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_GameInputMotionEventProcessorAPI5 or org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5.jclinit;
        if ((JR.same($jsf_GameInputMotionEventProcessorAPI5__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameInputMotionEventProcessorAPI5__instance = JR.c('org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5').new.jinit_GameInputMotionEventProcessorAPI5_0();
        }
        return $jsf_GameInputMotionEventProcessorAPI5__instance;
    }
    method jinit_GameInputMotionEventProcessorAPI5_0() {
        self.jinit_BaseGameInputMotionEventProcessor_0();
        self.initFields_GameInputMotionEventProcessorAPI5();
        my $size = JR.c('org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5').getInstance_0().jf_MAX_POINTERS;
        $!jf_motionRecognizerArray = JR.newArray($size, Any);
        $!jf_TOTAL_MINUS_ONE = $size;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_motionRecognizerArray[$index] = JR.c('org::allbinary::input::motion::AllMotionRecognizer').new.jinit_AllMotionRecognizer_0();
        }
        }
        self;
    }
    method isValid_1($pointerId is copy) {
        if (($pointerId > $!jf_TOTAL_MINUS_ONE)) {
            my $message = 'Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ';
            JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2((JR.s($message) ~ JR.str($pointerId)), self);
            return False;
        } else {
            return True;
        }
    }
    method process_1($motionEvent is copy) {
        {
            my $action = $motionEvent.getAction_0();
            my $total = $!jf_motionRecognizerArray.elems;
            if (($total > $motionEvent.getPointerCount_0())) {
                $total = $motionEvent.getPointerCount_0();
            } else {
                my $message = 'Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ';
                JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2((JR.s($message) ~ JR.str($motionEvent.getPointerCount_0())), self);
            }
            my $totalMinusOne = JR.i32($total - 1);
            if ((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_DOWN))) {
                {
                    my $pointerIndex = $totalMinusOne;
                    loop (; ($pointerIndex >= 0); JR.inc('INT', $pointerIndex, -1)) {
                    my $pointerId = $motionEvent.getPointerId_1($pointerIndex);
                    if (self.isValid_1($pointerId)) {
                        my $scalableListener = $!jf_displayInfo.getScalableListener_0();
                        my $x = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getX_1($pointerIndex), $!jf_displayInfo.getLeft_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        my $y = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getY_1($pointerIndex), $!jf_displayInfo.getTop_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        $!jf_motionRecognizerArray[$pointerId].processStartMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
                    }
                }
                }
            } elsif (((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_UP)) || (JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_CANCEL)))) {
                {
                    my $pointerIndex = $totalMinusOne;
                    loop (; ($pointerIndex >= 0); JR.inc('INT', $pointerIndex, -1)) {
                    my $pointerId = $motionEvent.getPointerId_1($pointerIndex);
                    if (self.isValid_1($pointerId)) {
                        my $scalableListener = $!jf_displayInfo.getScalableListener_0();
                        my $x = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getX_1($pointerIndex), $!jf_displayInfo.getLeft_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        my $y = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getY_1($pointerIndex), $!jf_displayInfo.getTop_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        $!jf_motionRecognizerArray[$pointerId].processEndMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
                    }
                }
                }
            } elsif ((JR.same($action, JR.c('android::view::MotionEvent').jsget_ACTION_MOVE))) {
                {
                    my $pointerIndex = $totalMinusOne;
                    loop (; ($pointerIndex >= 0); JR.inc('INT', $pointerIndex, -1)) {
                    my $pointerId = $motionEvent.getPointerId_1($pointerIndex);
                    if (self.isValid_1($pointerId)) {
                        my $scalableListener = $!jf_displayInfo.getScalableListener_0();
                        my $x = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getX_1($pointerIndex), $!jf_displayInfo.getLeft_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        my $y = JR.d2i((JR.ddiv((JR.arith('MINUS', $motionEvent.getY_1($pointerIndex), $!jf_displayInfo.getTop_0())), $scalableListener.getRatio_1($!jf_displayInfo.getRatio_0()))));
                        $!jf_motionRecognizerArray[$pointerId].processDraggedMotionEvent_4($x, $y, $motionEvent.getDeviceId_0(), 0);
                    }
                }
                }
            }
            CATCH { default {
                my $jcaughtN69958 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69958, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69958;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN69958);
                }
            } }
        }
    }
}


JR.register('org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5', org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5);

