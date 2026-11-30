# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchMotionGestureFactory;
my $jsf_TouchMotionGestureFactory__instance = Any;

class org::allbinary::input::motion::gesture::TouchMotionGestureFactory is java::lang::Object {
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_PRESSED is rw = Any;
    has $.jf_RELEASED is rw = Any;
    has $.jf_DIAGONAL_DOWN_RIGHT is rw = Any;
    has $.jf_DIAGONAL_DOWN_LEFT is rw = Any;
    has $.jf_DIAGONAL_UP_RIGHT is rw = Any;
    has $.jf_DIAGONAL_UP_LEFT is rw = Any;
    has $.jf_SCROLL_UP is rw = Any;
    has $.jf_SCROLL_DOWN is rw = Any;
    has $.jf_NO_MOTION is rw = Any;
    has $.jf_LAST_MOTION is rw = Any;

    submethod TWEAK() { $jci_TouchMotionGestureFactory or org::allbinary::input::motion::gesture::TouchMotionGestureFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchMotionGestureFactory;
        $jci_TouchMotionGestureFactory = True;
        $jsf_TouchMotionGestureFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_TouchMotionGestureFactory or org::allbinary::input::motion::gesture::TouchMotionGestureFactory.jclinit; $jsf_TouchMotionGestureFactory__instance }

    method initFields_TouchMotionGestureFactory() {
        self;
    }
    method getInstance_0() {
        $jci_TouchMotionGestureFactory or org::allbinary::input::motion::gesture::TouchMotionGestureFactory.jclinit;
        if ((JR.same($jsf_TouchMotionGestureFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_TouchMotionGestureFactory__instance = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').new.jinit_TouchMotionGestureFactory_0();
        }
        return $jsf_TouchMotionGestureFactory__instance;
    }
    method jinit_TouchMotionGestureFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchMotionGestureFactory();
        my $MAX = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        $!jf_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 3), 'Left Touch');
        $!jf_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 4), 'Right Touch');
        $!jf_UP = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 5), 'Up Touch');
        $!jf_DOWN = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 6), 'Down Touch');
        $!jf_PRESSED = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 7), 'Screen Press');
        $!jf_RELEASED = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 8), 'Released');
        $!jf_DIAGONAL_DOWN_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 9), 'Diagonal Dn R');
        $!jf_DIAGONAL_DOWN_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 10), 'Diagonal Dn L');
        $!jf_DIAGONAL_UP_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 11), 'Diagonal Up R');
        $!jf_DIAGONAL_UP_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 12), 'Diagonal Up L');
        $!jf_SCROLL_UP = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 13), 'Scroll Up');
        $!jf_SCROLL_DOWN = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 14), 'Scroll Down');
        $!jf_NO_MOTION = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 2), 'No Motion');
        $!jf_LAST_MOTION = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 19), 'Last Motion');
        self;
    }
}


JR.register('org::allbinary::input::motion::gesture::TouchMotionGestureFactory', org::allbinary::input::motion::gesture::TouchMotionGestureFactory);

