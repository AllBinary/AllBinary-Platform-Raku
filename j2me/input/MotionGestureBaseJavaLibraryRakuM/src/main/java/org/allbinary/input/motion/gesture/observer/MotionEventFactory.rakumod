# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface;
my $jci_MotionEventFactory;
my $jsf_MotionEventFactory__index = 0;

class org::allbinary::input::motion::gesture::observer::MotionEventFactory is java::lang::Object does org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface {
    has $.jf_source is rw = Any;
    has $.jf_id is rw = 0;

    submethod TWEAK() { $jci_MotionEventFactory or org::allbinary::input::motion::gesture::observer::MotionEventFactory.jclinit; }

    method jclinit() {
        return if $jci_MotionEventFactory;
        $jci_MotionEventFactory = True;
    }
    method jsget_index() is rw { $jci_MotionEventFactory or org::allbinary::input::motion::gesture::observer::MotionEventFactory.jclinit; $jsf_MotionEventFactory__index }

    method initFields_MotionEventFactory() {
        self;
    }
    method jinit_MotionEventFactory_2($source is copy, $id is copy) {
        self.jinit_Object_0();
        self.initFields_MotionEventFactory();
        $!jf_source = $source;
        $!jf_id = $id;
        $jsf_MotionEventFactory__index = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_LAST_MOTION.getId_0();
        self;
    }
    method getInstance_0() {
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        my $input = $inputFactory.getInstanceById_1(JR.postInc('INT', $jsf_MotionEventFactory__index, 1));
        if ((JR.same($input, $inputFactory.jf_NO_INPUT))) {
            return JR.c('org::allbinary::input::motion::gesture::observer::MotionGestureEvent').new.jinit_MotionGestureEvent_3($!jf_source, $!jf_id, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_NO_MOTION);
        } else {
            return JR.c('org::allbinary::input::motion::gesture::observer::MotionGestureEvent').new.jinit_MotionGestureEvent_3($!jf_source, $!jf_id, $input);
        }
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::MotionEventFactory', org::allbinary::input::motion::gesture::observer::MotionEventFactory);

