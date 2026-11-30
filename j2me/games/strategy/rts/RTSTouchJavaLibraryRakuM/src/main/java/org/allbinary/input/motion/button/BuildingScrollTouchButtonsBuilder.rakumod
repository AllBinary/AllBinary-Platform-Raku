# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_BuildingScrollTouchButtonsBuilder;

class org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BuildingScrollTouchButtonsBuilder or org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_BuildingScrollTouchButtonsBuilder;
        $jci_BuildingScrollTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_BuildingScrollTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BuildingScrollTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_BuildingScrollTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
            my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
            my $basicTouchButtonCellPositionFactory = JR.c('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory').new.jinit_BasicTouchButtonCellPositionFactory_0();
            my $LEFT = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_LEFT, JR.c('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_TOP_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            my $RIGHT = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_RIGHT, JR.c('org::allbinary::input::motion::button::TouchButtonStrafeRightResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_TOP_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
            $list.add_1($LEFT);
            $list.add_1($RIGHT);
            return $list;
            CATCH { default {
                my $jcaughtN69183 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69183, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69183;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN69183);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder', org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder);

