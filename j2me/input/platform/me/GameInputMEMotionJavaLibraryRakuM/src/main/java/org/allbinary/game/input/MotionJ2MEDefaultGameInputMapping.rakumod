# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::PersistentInputMapping;
my $jci_MotionJ2MEDefaultGameInputMapping;

class org::allbinary::game::input::MotionJ2MEDefaultGameInputMapping is org::allbinary::game::input::mapping::PersistentInputMapping {

    submethod TWEAK() { $jci_MotionJ2MEDefaultGameInputMapping or org::allbinary::game::input::MotionJ2MEDefaultGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_MotionJ2MEDefaultGameInputMapping;
        $jci_MotionJ2MEDefaultGameInputMapping = True;
        org::allbinary::game::input::mapping::PersistentInputMapping.jclinit;
    }

    method initFields_MotionJ2MEDefaultGameInputMapping() {
        self;
    }
    method jinit_MotionJ2MEDefaultGameInputMapping_0() {
        self.jinit_PersistentInputMapping_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_DEFAULT_INPUT_MAPPING_RECORD_ID);
        self.initFields_MotionJ2MEDefaultGameInputMapping();
        my $inputToGameKeyMapping = self.getInputMapping_0();
        my $gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $gameKeyFactory.jf_KEY_NUM2);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $gameKeyFactory.jf_KEY_NUM4);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $gameKeyFactory.jf_KEY_NUM6);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $gameKeyFactory.jf_KEY_NUM8);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $gameKeyFactory.jf_GAME_A);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM3, $gameKeyFactory.jf_GAME_B);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $gameKeyFactory.jf_GAME_C);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $gameKeyFactory.jf_GAME_D);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEVEL_DOWN, $gameKeyFactory.jf_LEVEL_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEVEL_UP, $gameKeyFactory.jf_LEVEL_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $gameKeyFactory.jf_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $gameKeyFactory.jf_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $gameKeyFactory.jf_LEFT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $gameKeyFactory.jf_RIGHT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_POUND, $gameKeyFactory.jf_KEY_POUND);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_STAR, $gameKeyFactory.jf_KEY_STAR);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $gameKeyFactory.jf_KEY_NUM1);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM3, $gameKeyFactory.jf_KEY_NUM3);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM5, $gameKeyFactory.jf_KEY_NUM5);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM7, $gameKeyFactory.jf_KEY_NUM7);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM9, $gameKeyFactory.jf_KEY_NUM9);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM0, $gameKeyFactory.jf_KEY_NUM0);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $gameKeyFactory.jf_FIRE);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_UP);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DOWN);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_LEFT);
        $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RIGHT);
        my $basicTouchInputFactory = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0();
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
        self;
    }
}


JR.register('org::allbinary::game::input::MotionJ2MEDefaultGameInputMapping', org::allbinary::game::input::MotionJ2MEDefaultGameInputMapping);

