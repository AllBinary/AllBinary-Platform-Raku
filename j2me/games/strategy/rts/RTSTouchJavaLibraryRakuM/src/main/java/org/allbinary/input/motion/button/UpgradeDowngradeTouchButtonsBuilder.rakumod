# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_UpgradeDowngradeTouchButtonsBuilder;

class org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_UpgradeDowngradeTouchButtonsBuilder or org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_UpgradeDowngradeTouchButtonsBuilder;
        $jci_UpgradeDowngradeTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_UpgradeDowngradeTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_UpgradeDowngradeTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_UpgradeDowngradeTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
            my $cellPositionFactory = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0();
            my $basicTouchButtonCellPositionFactory = JR.c('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory').new.jinit_BasicTouchButtonCellPositionFactory_0();
            if (((!JR.same($basicTouchButtonCellPositionFactory.jf_SECOND_FROM_TOP_LEFT, $cellPositionFactory.jf_NONE)) && (!JR.same($basicTouchButtonCellPositionFactory.jf_SECOND_FROM_TOP_RIGHT, $cellPositionFactory.jf_NONE)))) {
                my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
                my $UP = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_SPECIAL_BUTTON_TWO, JR.c('org::allbinary::game::input::resource::TouchButtonUpgradeResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_SECOND_FROM_TOP_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
                my $DOWN = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_SPECIAL_BUTTON_ONE, JR.c('org::allbinary::game::input::resource::TouchButtonDowngradeResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.jf_SECOND_FROM_TOP_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0());
                $list.add_1($UP);
                $list.add_1($DOWN);
            }
            return $list;
            CATCH { default {
                my $jcaughtN69355 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69355, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69355;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN69355);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder', org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder);

