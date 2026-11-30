# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyEventFactory;
my $jsf_GameKeyEventFactory__instance = Any;

class org::allbinary::game::input::event::GameKeyEventFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_TOUCH_BUTTON_SOURCE_ID is rw = 0;
    has $.jf_MOTION_GESTURE_SOURCE_ID is rw = 0;
    has $.jf_MAX_SOURCES is rw = 0;
    has $.jf_ARRAY is rw = Any;

    submethod TWEAK() { $jci_GameKeyEventFactory or org::allbinary::game::input::event::GameKeyEventFactory.jclinit; }

    method jclinit() {
        return if $jci_GameKeyEventFactory;
        $jci_GameKeyEventFactory = True;
        $jsf_GameKeyEventFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameKeyEventFactory or org::allbinary::game::input::event::GameKeyEventFactory.jclinit; $jsf_GameKeyEventFactory__instance }

    method initFields_GameKeyEventFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_TOUCH_BUTTON_SOURCE_ID = 2;
        $!jf_MOTION_GESTURE_SOURCE_ID = 3;
        $!jf_MAX_SOURCES = 4;
        $!jf_ARRAY = JR.newArray2($!jf_MAX_SOURCES, JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        self;
    }
    method getInstance_0() {
        $jci_GameKeyEventFactory or org::allbinary::game::input::event::GameKeyEventFactory.jclinit;
        if ((JR.same($jsf_GameKeyEventFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameKeyEventFactory__instance = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').new.jinit_GameKeyEventFactory_0();
        }
        return $jsf_GameKeyEventFactory__instance;
    }
    method jinit_GameKeyEventFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyEventFactory();
        self;
    }
    method init_0() {
        my $nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        my $size = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        {
            my $index = $!jf_MAX_SOURCES;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            {
                my $index2 = $size;
                loop (; (JR.inc('INT', $index2, -1) >= 0); ) {
                $!jf_ARRAY[$index][$index2] = JR.c('org::allbinary::game::input::event::GameKeyEvent').createEvent_3($nullUtil.jf_NULL_OBJECT, $index, $index2);
            }
            }
        }
        }
    }
    method getInstanceForKey_2($anyType is copy, $key is copy) {
        my $gameKeyEvent = $!jf_ARRAY[$anyType.getSourceId_0()][$key];
        return $gameKeyEvent;
    }
    method getInstanceForInput_2($anyType is copy, $input is copy) {
        my $gameKeyEvent = $!jf_ARRAY[$anyType.getSourceId_0()][$input.getId_0()];
        return $gameKeyEvent;
    }
}


JR.register('org::allbinary::game::input::event::GameKeyEventFactory', org::allbinary::game::input::event::GameKeyEventFactory);

