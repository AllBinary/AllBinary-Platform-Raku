# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_BasicNeededTouchButtonsBuilder;

class org::allbinary::input::motion::button::BasicNeededTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicNeededTouchButtonsBuilder or org::allbinary::input::motion::button::BasicNeededTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_BasicNeededTouchButtonsBuilder;
        $jci_BasicNeededTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_BasicNeededTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BasicNeededTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_BasicNeededTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
            my $basicTouchButtonCellPositionFactory = JR.c('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory').new.jinit_BasicTouchButtonCellPositionFactory_0();
            my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
            my $animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
            my $UP = JR.c('org::allbinary::input::motion::button::TouchButton').new.jinit_TouchButton_7(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_UP, $animationInterface, $animationInterface, $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_SECOND_FROM_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $DOWN = JR.c('org::allbinary::input::motion::button::TouchButton').new.jinit_TouchButton_7(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_DOWN, $animationInterface, $animationInterface, $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $LEFT = JR.c('org::allbinary::input::motion::button::TouchButton').new.jinit_TouchButton_7(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_LEFT, $animationInterface, $animationInterface, $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_SECOND_FROM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $RIGHT = JR.c('org::allbinary::input::motion::button::TouchButton').new.jinit_TouchButton_7(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_RIGHT, $animationInterface, $animationInterface, $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            $list.add_1($UP);
            $list.add_1($DOWN);
            $list.add_1($LEFT);
            $list.add_1($RIGHT);
            return $list;
            CATCH { default {
                my $jcaughtN69392 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69392, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69392;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_LIST, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN69392);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::BasicNeededTouchButtonsBuilder', org::allbinary::input::motion::button::BasicNeededTouchButtonsBuilder);

