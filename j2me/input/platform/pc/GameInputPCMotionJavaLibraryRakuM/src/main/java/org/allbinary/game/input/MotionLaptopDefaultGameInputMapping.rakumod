# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::PersistentInputMapping;
my $jci_MotionLaptopDefaultGameInputMapping;

class org::allbinary::game::input::MotionLaptopDefaultGameInputMapping is org::allbinary::game::input::mapping::PersistentInputMapping {

    submethod TWEAK() { $jci_MotionLaptopDefaultGameInputMapping or org::allbinary::game::input::MotionLaptopDefaultGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_MotionLaptopDefaultGameInputMapping;
        $jci_MotionLaptopDefaultGameInputMapping = True;
        org::allbinary::game::input::mapping::PersistentInputMapping.jclinit;
    }

    method initFields_MotionLaptopDefaultGameInputMapping() {
        self;
    }
    method jinit_MotionLaptopDefaultGameInputMapping_0() {
        self.jinit_PersistentInputMapping_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_DEFAULT_INPUT_MAPPING_RECORD_ID);
        self.initFields_MotionLaptopDefaultGameInputMapping();
        my $pcKeyFactory = JR.c('org::allbinary::game::input::PCKeyFactory').getInstance_0();
        my $inputToGameKeyMapping = self.getInputMapping_0();
        my $gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        my $touchMotionGestureFactory = JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        my $basicTouchInputFactory = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0();
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_FIRE, $pcKeyFactory.jf_ENTER);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $pcKeyFactory.jf_FOUR);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $pcKeyFactory.jf__P);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $pcKeyFactory.jf_p);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf_DPAD_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf_DPAD_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf_DPAD_LEFT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf_DPAD_RIGHT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $pcKeyFactory.jf__Y);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $pcKeyFactory.jf__I);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf__U);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf__H);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf__J);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf__N);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM5, $pcKeyFactory.jf__M);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $pcKeyFactory.jf_y);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $pcKeyFactory.jf_i);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf_u);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf_h);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf_j);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf_n);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM5, $pcKeyFactory.jf_m);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $pcKeyFactory.jf__Q);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $pcKeyFactory.jf__E);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf__W);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf__A);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf__D);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf__S);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM5, $pcKeyFactory.jf__X);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $pcKeyFactory.jf_q);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $pcKeyFactory.jf_e);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf_w);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf_a);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf_d);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf_s);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM5, $pcKeyFactory.jf_x);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $touchMotionGestureFactory.jf_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $touchMotionGestureFactory.jf_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $touchMotionGestureFactory.jf_LEFT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $touchMotionGestureFactory.jf_RIGHT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $basicTouchInputFactory.jf_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $basicTouchInputFactory.jf_LEFT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $basicTouchInputFactory.jf_RIGHT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $basicTouchInputFactory.jf_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM0, $basicTouchInputFactory.jf_SPECIAL_BUTTON_FIVE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $basicTouchInputFactory.jf_SPECIAL_BUTTON_FOUR);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $basicTouchInputFactory.jf_SPECIAL_BUTTON_THREE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $basicTouchInputFactory.jf_SPECIAL_BUTTON_TWO);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM3, $basicTouchInputFactory.jf_SPECIAL_BUTTON_ONE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM2, $basicTouchInputFactory.jf_SPECIAL_BUTTON_SIX);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM3, $pcKeyFactory.jf_THREE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM0, $pcKeyFactory.jf_ZERO);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM0, $pcKeyFactory.jf_ONE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM0, $pcKeyFactory.jf_SPACE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_POUND, $pcKeyFactory.jf_DEL);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_POUND, $pcKeyFactory.jf_TWO);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_STAR, $pcKeyFactory.jf_ESCAPE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_STAR, $pcKeyFactory.jf_STAR);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEVEL_DOWN, $pcKeyFactory.jf_COMMA);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEVEL_UP, $pcKeyFactory.jf_PERIOD);
        self;
    }
}


JR.register('org::allbinary::game::input::MotionLaptopDefaultGameInputMapping', org::allbinary::game::input::MotionLaptopDefaultGameInputMapping);

