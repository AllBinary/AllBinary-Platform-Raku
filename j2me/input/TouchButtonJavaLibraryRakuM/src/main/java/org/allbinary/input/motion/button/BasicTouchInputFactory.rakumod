# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTouchInputFactory;
my $jsf_BasicTouchInputFactory__instance = Any;

class org::allbinary::input::motion::button::BasicTouchInputFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY is rw = Any;
    has $.jf_SPECIAL_BUTTON_EIGHT_TESTING_ONLY is rw = Any;
    has $.jf_SPECIAL_BUTTON_SIX is rw = Any;
    has $.jf_SPECIAL_BUTTON_FIVE is rw = Any;
    has $.jf_SPECIAL_BUTTON_FOUR is rw = Any;
    has $.jf_SPECIAL_BUTTON_THREE is rw = Any;
    has $.jf_SPECIAL_BUTTON_TWO is rw = Any;
    has $.jf_SPECIAL_BUTTON_ONE is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_initialized is rw = False;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_BasicTouchInputFactory or org::allbinary::input::motion::button::BasicTouchInputFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTouchInputFactory;
        $jci_BasicTouchInputFactory = True;
        $jsf_BasicTouchInputFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_BasicTouchInputFactory or org::allbinary::input::motion::button::BasicTouchInputFactory.jclinit; $jsf_BasicTouchInputFactory__instance }

    method initFields_BasicTouchInputFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_initialized = False;
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_BasicTouchInputFactory or org::allbinary::input::motion::button::BasicTouchInputFactory.jclinit;
        if ((JR.same($jsf_BasicTouchInputFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_BasicTouchInputFactory__instance = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').new.jinit_BasicTouchInputFactory_0();
        }
        return $jsf_BasicTouchInputFactory__instance;
    }
    method jinit_BasicTouchInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicTouchInputFactory();
        my $MAX = JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX;
        $!jf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 41), 'Button 7 - Testing Only May Cross Over Key Values');
        $!jf_SPECIAL_BUTTON_EIGHT_TESTING_ONLY = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 42), 'Button 8 - Testing Only May Cross Over Key Values');
        $!jf_SPECIAL_BUTTON_SIX = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 30), 'Button 6');
        $!jf_SPECIAL_BUTTON_FIVE = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 31), 'Button 5');
        $!jf_SPECIAL_BUTTON_FOUR = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 32), 'Button 4');
        $!jf_SPECIAL_BUTTON_THREE = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 33), 'Button 3');
        $!jf_SPECIAL_BUTTON_TWO = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 34), 'Button 2');
        $!jf_SPECIAL_BUTTON_ONE = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 35), 'Button 1');
        $!jf_UP = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 36), 'Up Button');
        $!jf_LEFT = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 37), 'Left Button');
        $!jf_RIGHT = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 38), 'Right Button');
        $!jf_DOWN = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 39), 'Down Button');
        $!jf_NONE = JR.c('org::allbinary::input::motion::button::TouchButtonInput').new.jinit_TouchButtonInput_2(JR.i32($MAX - 40), 'No Button');
        self;
    }
    method init_1($inputToGameKeyMapping is copy) {
        if ((!$!jf_initialized)) {
            $!jf_initialized = True;
            $!jf_list.add_1($!jf_UP);
            $!jf_list.add_1($!jf_LEFT);
            $!jf_list.add_1($!jf_RIGHT);
            $!jf_list.add_1($!jf_DOWN);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_TWO);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_FOUR);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_THREE);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_ONE);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_FIVE);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_SIX);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_SIX);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY);
            $!jf_list.add_1($!jf_SPECIAL_BUTTON_EIGHT_TESTING_ONLY);
            self.updateAllFromList_2($!jf_list, $inputToGameKeyMapping);
        }
    }
    method updateAll_1($inputToGameKeyMapping is copy) {
        self.updateAllFromList_2($!jf_list, $inputToGameKeyMapping);
    }
    method updateAllFromList_2($list is copy, $inputToGameKeyMapping is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).appendint_1($list.size_0()).toString_0(), self, 'updateAll');
        my $touchButtonInput = Any;
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $touchButtonInput = $list.jf_objectArray[$index];
            $touchButtonInput.update_1($inputToGameKeyMapping);
        }
        }
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::input::motion::button::BasicTouchInputFactory', org::allbinary::input::motion::button::BasicTouchInputFactory);

