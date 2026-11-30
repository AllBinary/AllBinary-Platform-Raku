# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionEventCircularPool;

class org::allbinary::input::motion::gesture::observer::MotionEventCircularPool is java::lang::Object {
    has $.jf_MIN is rw = 0;
    has $.jf_eventPool is rw = Any;

    submethod TWEAK() { $jci_MotionEventCircularPool or org::allbinary::input::motion::gesture::observer::MotionEventCircularPool.jclinit; }

    method jclinit() {
        return if $jci_MotionEventCircularPool;
        $jci_MotionEventCircularPool = True;
    }

    method initFields_MotionEventCircularPool() {
        $!jf_MIN = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_LAST_MOTION.getId_0();
        $!jf_eventPool = JR.c('org::allbinary::logic::util::event::AllBinaryEventCircularPool').new.jinit_AllBinaryEventCircularPool_1(JR.i32((JR.i32(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX - 1)) - $!jf_MIN));
        self;
    }
    method createPool_1($id is copy) {
        $jci_MotionEventCircularPool or org::allbinary::input::motion::gesture::observer::MotionEventCircularPool.jclinit;
        return JR.c('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool').new.jinit_MotionEventCircularPool_1($id);
    }
    method jinit_MotionEventCircularPool_1($id is copy) {
        self.jinit_Object_0();
        self.initFields_MotionEventCircularPool();
        $!jf_eventPool.initAllBinaryEventCircularPool_1(JR.c('org::allbinary::input::motion::gesture::observer::MotionEventFactory').new.jinit_MotionEventFactory_2($!jf_eventPool, $id));
        self;
    }
    method getInstance_1($motionGestureInput is copy) {
        return $!jf_eventPool.getInstance_1(JR.i32($motionGestureInput.getId_0() - $!jf_MIN));
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool', org::allbinary::input::motion::gesture::observer::MotionEventCircularPool);

