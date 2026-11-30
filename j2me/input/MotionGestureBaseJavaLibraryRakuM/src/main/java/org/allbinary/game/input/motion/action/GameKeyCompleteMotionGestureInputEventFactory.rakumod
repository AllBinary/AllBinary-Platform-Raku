# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyCompleteMotionGestureInputEventFactory;
my $jsf_GameKeyCompleteMotionGestureInputEventFactory__SINGLETON = Any;

class org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_eventList is rw = Any;

    submethod TWEAK() { $jci_GameKeyCompleteMotionGestureInputEventFactory or org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory.jclinit; }

    method jclinit() {
        return if $jci_GameKeyCompleteMotionGestureInputEventFactory;
        $jci_GameKeyCompleteMotionGestureInputEventFactory = True;
        $jsf_GameKeyCompleteMotionGestureInputEventFactory__SINGLETON = JR.c('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory').new.jinit_GameKeyCompleteMotionGestureInputEventFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_GameKeyCompleteMotionGestureInputEventFactory or org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory.jclinit; $jsf_GameKeyCompleteMotionGestureInputEventFactory__SINGLETON }

    method initFields_GameKeyCompleteMotionGestureInputEventFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_eventList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_GameKeyCompleteMotionGestureInputEventFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyCompleteMotionGestureInputEventFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameKeyCompleteMotionGestureInputEventFactory or org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory.jclinit;
        return $jsf_GameKeyCompleteMotionGestureInputEventFactory__SINGLETON;
    }
    method add_1($gameKeyCompleteMotionGestureInputEvent is copy) {
        $!jf_eventList.add_1($gameKeyCompleteMotionGestureInputEvent);
    }
    method updateAll_0() {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).appendint_1($!jf_eventList.size_0()).toString_0(), self, 'updateAll');
        {
            my $index = JR.i32($!jf_eventList.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $gameKeyCompleteMotionGestureInputEvent = $!jf_eventList.jf_objectArray[$index];
            $gameKeyCompleteMotionGestureInputEvent.update_0();
        }
        }
    }
}


JR.register('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory', org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory);

