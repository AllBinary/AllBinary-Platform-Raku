# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::ProcessPaintable;
need org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface;
my $jci_TouchButtonsPaintableComposite;

class org::allbinary::input::motion::button::TouchButtonsPaintableComposite is org::allbinary::graphics::paint::ProcessPaintable does org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputMappingInterface is rw = Any;
    has $.jf_touchButtonsPaintable is rw = Any;
    has $.jf_timeHelper is rw = Any;
    has $.jf_released is rw = False;
    has $.jf_METHOD_NAME is rw = Any;
    has $.jf_RELEASE is rw = Any;
    has $.jf_FAST_REPEAT is rw = Any;
    has $.jf_IGNORE is rw = Any;

    submethod TWEAK() { $jci_TouchButtonsPaintableComposite or org::allbinary::input::motion::button::TouchButtonsPaintableComposite.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsPaintableComposite;
        $jci_TouchButtonsPaintableComposite = True;
        org::allbinary::graphics::paint::ProcessPaintable.jclinit;
    }

    method initFields_TouchButtonsPaintableComposite() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(250);
        $!jf_released = True;
        $!jf_METHOD_NAME = 'onCompleteMotionGestureInputEvent';
        $!jf_RELEASE = 'Ignoring: MotionGestureInput Release';
        $!jf_FAST_REPEAT = 'Ignoring: MotionGestureInput Repeated To Quickly';
        $!jf_IGNORE = 'Ignoring: Until Released';
        self;
    }
    method jinit_TouchButtonsPaintableComposite_2($inputMappingInterface is copy, $basicColor is copy) {
        self.jinit_ProcessPaintable_0();
        self.initFields_TouchButtonsPaintableComposite();
        $!jf_inputMappingInterface = $inputMappingInterface;
        JR.c('org::allbinary::game::input::CompleteMotionGestureInputEventHandler').getInstance_0().addListenerInterface_1(self);
        $!jf_touchButtonsPaintable = JR.c('org::allbinary::input::motion::button::TouchButtonsMappingPaintable').new.jinit_TouchButtonsMappingPaintable_1($basicColor);
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent is copy) {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'onCompleteMotionGestureInputEvent');
            my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
            my $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            my $gameKey = $gameKeyCompleteMotionGestureInputEvent.getGameKey_0();
            my $motionGestureInput = $completeMotionGestureInputEvent.getMotionGestureInput_0();
            if ((JR.same($motionGestureInput, $touchMotionGestureFactory.jf_RELEASED))) {
                $!jf_logUtil.putF_3($!jf_RELEASE, self, $!jf_METHOD_NAME);
                $!jf_released = True;
                return;
            }
            if (((JR.same($motionGestureInput, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION)) && (!$!jf_timeHelper.isTimeTNT_0()))) {
                $!jf_logUtil.putF_3($!jf_FAST_REPEAT, self, $!jf_METHOD_NAME);
                return;
            }
            if ((!$!jf_released)) {
                $!jf_logUtil.putF_3($!jf_IGNORE, self, $!jf_METHOD_NAME);
                return;
            }
            $!jf_released = False;
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('GameKey: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($gameKey)).append_1(' MotionGestureInput: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($motionGestureInput)).toString_0(), self, $!jf_METHOD_NAME);
            $!jf_inputMappingInterface.processInputMapping_2($gameKey, $motionGestureInput);
            CATCH { default {
                my $jcaughtN70173 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70173, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70173;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN70173);
                }
            } }
        }
    }
    method process_0() {
        JR.c('org::allbinary::game::input::CompleteMotionGestureInputEventHandler').getInstance_0().removeListener_1(self);
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsPaintableComposite', org::allbinary::input::motion::button::TouchButtonsPaintableComposite);

