# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrientationMotionGestureFactory;
my $jsf_OrientationMotionGestureFactory__instance = Any;

class org::allbinary::input::gyro::OrientationMotionGestureFactory is java::lang::Object {
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_ROLL_LEFT is rw = Any;
    has $.jf_ROLL_RIGHT is rw = Any;

    submethod TWEAK() { $jci_OrientationMotionGestureFactory or org::allbinary::input::gyro::OrientationMotionGestureFactory.jclinit; }

    method jclinit() {
        return if $jci_OrientationMotionGestureFactory;
        $jci_OrientationMotionGestureFactory = True;
        $jsf_OrientationMotionGestureFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_OrientationMotionGestureFactory or org::allbinary::input::gyro::OrientationMotionGestureFactory.jclinit; $jsf_OrientationMotionGestureFactory__instance }

    method initFields_OrientationMotionGestureFactory() {
        self;
    }
    method getInstance_0() {
        $jci_OrientationMotionGestureFactory or org::allbinary::input::gyro::OrientationMotionGestureFactory.jclinit;
        if ((JR.same($jsf_OrientationMotionGestureFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_OrientationMotionGestureFactory__instance = JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').new.jinit_OrientationMotionGestureFactory_0();
        }
        return $jsf_OrientationMotionGestureFactory__instance;
    }
    method jinit_OrientationMotionGestureFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrientationMotionGestureFactory();
        my $MAX = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        $!jf_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 20), 'Left Orient');
        $!jf_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 21), 'Right Orient');
        $!jf_UP = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 22), 'Up Orient');
        $!jf_DOWN = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 23), 'Down Orient');
        $!jf_ROLL_LEFT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 24), 'Roll Left');
        $!jf_ROLL_RIGHT = JR.c('org::allbinary::input::motion::gesture::MotionGestureInput').new.jinit_MotionGestureInput_2(JR.i32($MAX - 25), 'Roll Right');
        self;
    }
}


JR.register('org::allbinary::input::gyro::OrientationMotionGestureFactory', org::allbinary::input::gyro::OrientationMotionGestureFactory);

