# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_BasicTouchButtonsBuilder;

class org::allbinary::input::motion::button::BasicTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicTouchButtonsBuilder or org::allbinary::input::motion::button::BasicTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_BasicTouchButtonsBuilder;
        $jci_BasicTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_BasicTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BasicTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_BasicTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
            my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
            my $basicTouchButtonCellPositionFactory = JR.c('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory').new.jinit_BasicTouchButtonCellPositionFactory_0();
            my $UP = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_UP, JR.c('org::allbinary::input::motion::button::TouchButtonUpResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_SECOND_FROM_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $DOWN = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_DOWN, JR.c('org::allbinary::input::motion::button::TouchButtonDownResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $LEFT = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_SPECIAL_BUTTON_FOUR, JR.c('org::allbinary::input::motion::button::TouchButtonTurnLeftResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_SECOND_FROM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $RIGHT = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_SPECIAL_BUTTON_THREE, JR.c('org::allbinary::input::motion::button::TouchButtonTurnRightResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_BOTTOM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            $list.add_1($UP);
            $list.add_1($LEFT);
            $list.add_1($RIGHT);
            $list.add_1($DOWN);
            return $list;
            CATCH { default {
                my $jcaughtN69238 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69238, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69238;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_LIST, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN69238);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::BasicTouchButtonsBuilder', org::allbinary::input::motion::button::BasicTouchButtonsBuilder);

