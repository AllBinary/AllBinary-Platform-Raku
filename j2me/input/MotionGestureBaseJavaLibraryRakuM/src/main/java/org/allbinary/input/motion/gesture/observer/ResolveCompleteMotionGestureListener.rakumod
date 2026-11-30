# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface;
my $jci_ResolveCompleteMotionGestureListener;

class org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener is java::lang::Object does org::allbinary::input::motion::gesture::observer::CompleteMotionGestureListenerInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ResolveCompleteMotionGestureListener or org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener.jclinit; }

    method jclinit() {
        return if $jci_ResolveCompleteMotionGestureListener;
        $jci_ResolveCompleteMotionGestureListener = True;
    }

    method initFields_ResolveCompleteMotionGestureListener() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ResolveCompleteMotionGestureListener_0() {
        self.jinit_Object_0();
        self.initFields_ResolveCompleteMotionGestureListener();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3('MotionGesture to CompleteMotionGesture Reciever', self, $commonStrings.jf_CONSTRUCTOR);
        JR.c('org::allbinary::game::input::CompleteMotionGestureInputEventHandler').getInstance_0().addListener_1(JR.c('org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener').new.jinit_GameKeyFromMotionGestureEventListener_0());
        self;
    }
    method onMotionGestureCompleted_1($list is copy) {
        my $configuration = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory').getInstance_0();
        my $commandActionsList = $configuration.getAssociateCommandActionsList_0();
        my $size = $commandActionsList.size_0();
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $association = $commandActionsList.jf_objectArray[$index];
            if (($association.isMotionGestureArrayEquals_1($list) == True)) {
                my $completeMotionGestureInputEvent = $association.getCommandAction_0();
                JR.c('org::allbinary::game::input::CompleteMotionGestureInputEventHandler').getInstance_0().fireEvent_1($completeMotionGestureInputEvent);
                last;
            }
        }
        }
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener', org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener);

