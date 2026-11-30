# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
use v6.d;
need JR;
need java::lang::Object;
my $jci_TrackballMotionGestureFactory;
my $jsf_TrackballMotionGestureFactory__instance = Any;

class org::allbinary::input::motion::gesture::TrackballMotionGestureFactory is java::lang::Object {
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;

    submethod TWEAK() { $jci_TrackballMotionGestureFactory or org::allbinary::input::motion::gesture::TrackballMotionGestureFactory.jclinit; }

    method jclinit() {
        return if $jci_TrackballMotionGestureFactory;
        $jci_TrackballMotionGestureFactory = True;
        $jsf_TrackballMotionGestureFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_TrackballMotionGestureFactory or org::allbinary::input::motion::gesture::TrackballMotionGestureFactory.jclinit; $jsf_TrackballMotionGestureFactory__instance }

    method initFields_TrackballMotionGestureFactory() {
        self;
    }
    method getInstance_0() {
        $jci_TrackballMotionGestureFactory or org::allbinary::input::motion::gesture::TrackballMotionGestureFactory.jclinit;
        if ((JR.same($jsf_TrackballMotionGestureFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_TrackballMotionGestureFactory__instance = JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').new.jinit_TrackballMotionGestureFactory_0();
        }
        return $jsf_TrackballMotionGestureFactory__instance;
    }
    method jinit_TrackballMotionGestureFactory_0() {
        self.jinit_Object_0();
        self.initFields_TrackballMotionGestureFactory();
        my $MAX = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        $!jf_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 26), 'L Trackball');
        $!jf_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 27), 'R Trackball');
        $!jf_UP = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 28), 'Up Trackball');
        $!jf_DOWN = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 29), 'D Trackball');
        self;
    }
}


JR.register('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory', org::allbinary::input::motion::gesture::TrackballMotionGestureFactory);

