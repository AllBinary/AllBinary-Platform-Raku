# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::PersistentInputMapping;
my $jci_NormalJ2MEDefaultGameInputMapping;

class org::allbinary::game::input::NormalJ2MEDefaultGameInputMapping is org::allbinary::game::input::mapping::PersistentInputMapping {

    submethod TWEAK() { $jci_NormalJ2MEDefaultGameInputMapping or org::allbinary::game::input::NormalJ2MEDefaultGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_NormalJ2MEDefaultGameInputMapping;
        $jci_NormalJ2MEDefaultGameInputMapping = True;
        org::allbinary::game::input::mapping::PersistentInputMapping.jclinit;
    }

    method initFields_NormalJ2MEDefaultGameInputMapping() {
        self;
    }
    method jinit_NormalJ2MEDefaultGameInputMapping_0() {
        self.jinit_PersistentInputMapping_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_DEFAULT_INPUT_MAPPING_RECORD_ID);
        self.initFields_NormalJ2MEDefaultGameInputMapping();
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
        self;
    }
}


JR.register('org::allbinary::game::input::NormalJ2MEDefaultGameInputMapping', org::allbinary::game::input::NormalJ2MEDefaultGameInputMapping);

