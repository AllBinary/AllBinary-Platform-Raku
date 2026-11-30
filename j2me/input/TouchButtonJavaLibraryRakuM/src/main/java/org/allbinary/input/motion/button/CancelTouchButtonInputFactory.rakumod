# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_CancelTouchButtonInputFactory;
my $jsf_CancelTouchButtonInputFactory__instance = Any;

class org::allbinary::input::motion::button::CancelTouchButtonInputFactory is java::lang::Object {
    has $.jf_cancelInputArray is rw = Any;

    submethod TWEAK() { $jci_CancelTouchButtonInputFactory or org::allbinary::input::motion::button::CancelTouchButtonInputFactory.jclinit; }

    method jclinit() {
        return if $jci_CancelTouchButtonInputFactory;
        $jci_CancelTouchButtonInputFactory = True;
        $jsf_CancelTouchButtonInputFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_CancelTouchButtonInputFactory or org::allbinary::input::motion::button::CancelTouchButtonInputFactory.jclinit; $jsf_CancelTouchButtonInputFactory__instance }

    method initFields_CancelTouchButtonInputFactory() {
        $!jf_cancelInputArray = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        self;
    }
    method getInstance_0() {
        $jci_CancelTouchButtonInputFactory or org::allbinary::input::motion::button::CancelTouchButtonInputFactory.jclinit;
        if ((JR.same($jsf_CancelTouchButtonInputFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_CancelTouchButtonInputFactory__instance = JR.c('org::allbinary::input::motion::button::CancelTouchButtonInputFactory').new.jinit_CancelTouchButtonInputFactory_0();
        }
        return $jsf_CancelTouchButtonInputFactory__instance;
    }
    method jinit_CancelTouchButtonInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_CancelTouchButtonInputFactory();
        my $basicTouchInputFactory = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0();
        {
            my $index = JR.i32($!jf_cancelInputArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_cancelInputArray[$index] = $basicTouchInputFactory.jf_NONE;
        }
        }
        $!jf_cancelInputArray[$basicTouchInputFactory.jf_UP.getSourceId_0()] = $basicTouchInputFactory.jf_DOWN;
        $!jf_cancelInputArray[$basicTouchInputFactory.jf_DOWN.getSourceId_0()] = $basicTouchInputFactory.jf_UP;
        $!jf_cancelInputArray[$basicTouchInputFactory.jf_LEFT.getSourceId_0()] = $basicTouchInputFactory.jf_RIGHT;
        $!jf_cancelInputArray[$basicTouchInputFactory.jf_RIGHT.getSourceId_0()] = $basicTouchInputFactory.jf_LEFT;
        self;
    }
    method getCancel_1($touchButtonInput is copy) {
        return $!jf_cancelInputArray[$touchButtonInput.getSourceId_0()];
    }
}


JR.register('org::allbinary::input::motion::button::CancelTouchButtonInputFactory', org::allbinary::input::motion::button::CancelTouchButtonInputFactory);

