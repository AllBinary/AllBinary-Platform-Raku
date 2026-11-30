# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTouchButtonCellPositionFactory;

class org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_TOP_RIGHT is rw = Any;
    has $.jf_TOP_LEFT is rw = Any;
    has $.jf_SECOND_FROM_TOP_LEFT is rw = Any;
    has $.jf_SECOND_FROM_TOP_RIGHT is rw = Any;
    has $.jf_TOP_SECOND_FROM_LEFT is rw = Any;
    has $.jf_TOP_SECOND_FROM_RIGHT is rw = Any;
    has $.jf_BOTTOM_RIGHT is rw = Any;
    has $.jf_BOTTOM_SECOND_FROM_RIGHT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_RIGHT is rw = Any;
    has $.jf_THIRD_FROM_BOTTOM_RIGHT is rw = Any;
    has $.jf_FOURTH_FROM_BOTTOM_RIGHT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT is rw = Any;
    has $.jf_BOTTOM_THIRD_FROM_RIGHT is rw = Any;
    has $.jf_BOTTOM_FOURTH_FROM_RIGHT is rw = Any;
    has $.jf_BOTTOM_SECOND_FROM_LEFT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_LEFT is rw = Any;
    has $.jf_THIRD_FROM_BOTTOM_LEFT is rw = Any;
    has $.jf_BOTTOM_LEFT is rw = Any;
    has $.jf_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT is rw = Any;

    submethod TWEAK() { $jci_BasicTouchButtonCellPositionFactory or org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTouchButtonCellPositionFactory;
        $jci_BasicTouchButtonCellPositionFactory = True;
    }

    method initFields_BasicTouchButtonCellPositionFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_BasicTouchButtonCellPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicTouchButtonCellPositionFactory();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        my $touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
        my $cellPositionFactory = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0();
        $cellPositionFactory.init_2($touchButtonLocationHelper.getTotalColumns_0(), $touchButtonLocationHelper.getTotalRows_0());
        $!jf_TOP_LEFT = $cellPositionFactory.getInstanceColRow_2(0, 0);
        $!jf_TOP_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), 0);
        $!jf_BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
        $!jf_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
        $!jf_BOTTOM_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 2), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
        $!jf_SECOND_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
        $!jf_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 2), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
        $!jf_BOTTOM_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
        $!jf_SECOND_FROM_BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
        $!jf_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
        if (($touchButtonLocationHelper.getTotalRows_0() > 2)) {
            $!jf_SECOND_FROM_TOP_LEFT = $cellPositionFactory.getInstanceColRow_2(0, 1);
            $!jf_SECOND_FROM_TOP_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), 1);
        } else {
            $!jf_SECOND_FROM_TOP_LEFT = $cellPositionFactory.jf_NONE;
            $!jf_SECOND_FROM_TOP_RIGHT = $cellPositionFactory.jf_NONE;
        }
        if (($touchButtonLocationHelper.getTotalRows_0() >= 4)) {
            $!jf_THIRD_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 3));
            $!jf_FOURTH_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 1), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 4));
            $!jf_THIRD_FROM_BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, JR.i32($touchButtonLocationHelper.getTotalRows_0() - 3));
        } else {
            $!jf_THIRD_FROM_BOTTOM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_FOURTH_FROM_BOTTOM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_THIRD_FROM_BOTTOM_LEFT = $cellPositionFactory.jf_NONE;
        }
        if (($touchButtonLocationHelper.getTotalColumns_0() >= 4)) {
            $!jf_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 3), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
            $!jf_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 4), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 2));
            $!jf_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 3), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
            $!jf_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 4), JR.i32($touchButtonLocationHelper.getTotalRows_0() - 1));
            $!jf_TOP_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, 0);
            $!jf_TOP_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2(JR.i32($touchButtonLocationHelper.getTotalColumns_0() - 2), 0);
        } else {
            $!jf_SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.jf_NONE;
            $!jf_TOP_SECOND_FROM_LEFT = $cellPositionFactory.jf_NONE;
            $!jf_TOP_SECOND_FROM_RIGHT = $cellPositionFactory.jf_NONE;
        }
        self;
    }
}


JR.register('org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory', org::allbinary::input::motion::button::BasicTouchButtonCellPositionFactory);

