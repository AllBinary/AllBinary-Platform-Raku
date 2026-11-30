# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_CompleteMotionGestureInputToGameMotionGestureInput;
my $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance = Any;

class org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit; }

    method jclinit() {
        return if $jci_CompleteMotionGestureInputToGameMotionGestureInput;
        $jci_CompleteMotionGestureInputToGameMotionGestureInput = True;
        $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance = JR.c('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput').new.jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
    }
    method jsget_instance() is rw { $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit; $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance }

    method initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        self.jinit_Object_0();
        self.initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        self;
    }
    method getInstance_0() {
        $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit;
        return $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance;
    }
    method init_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Compound Motion Gestures', self, $commonStrings.jf_INIT);
            my $motionGestureConfiguration = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory').getInstance_0();
            my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_DIAGONAL_DOWN_LEFT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_DIAGONAL_DOWN_RIGHT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_DIAGONAL_UP_LEFT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_DIAGONAL_UP_RIGHT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_LEFT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_RIGHT);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_DOWN);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_UP);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction').getInstance_0());
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.add_1($touchMotionGestureFactory.jf_RELEASED);
            $motionGestureConfiguration.addMotionGestureAction_2($list, JR.c('org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction').getInstance_0());
            CATCH { default {
                my $jcaughtN69676 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69676, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69676;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN69676);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput', org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput);

