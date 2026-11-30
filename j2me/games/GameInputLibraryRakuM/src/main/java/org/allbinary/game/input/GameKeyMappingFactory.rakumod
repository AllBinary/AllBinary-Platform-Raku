# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyMappingFactory;
my $jsf_GameKeyMappingFactory__instance = Any;

class org::allbinary::game::input::GameKeyMappingFactory is java::lang::Object {
    has $.jf_intKeyToGameKey is rw = Any;

    submethod TWEAK() { $jci_GameKeyMappingFactory or org::allbinary::game::input::GameKeyMappingFactory.jclinit; }

    method jclinit() {
        return if $jci_GameKeyMappingFactory;
        $jci_GameKeyMappingFactory = True;
        $jsf_GameKeyMappingFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameKeyMappingFactory or org::allbinary::game::input::GameKeyMappingFactory.jclinit; $jsf_GameKeyMappingFactory__instance }

    method initFields_GameKeyMappingFactory() {
        $!jf_intKeyToGameKey = JR.newArray(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX, Any);
        self;
    }
    method getInstance_0() {
        $jci_GameKeyMappingFactory or org::allbinary::game::input::GameKeyMappingFactory.jclinit;
        if ((JR.same($jsf_GameKeyMappingFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameKeyMappingFactory__instance = JR.c('org::allbinary::game::input::GameKeyMappingFactory').new.jinit_GameKeyMappingFactory_0();
        }
        return $jsf_GameKeyMappingFactory__instance;
    }
    method jinit_GameKeyMappingFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyMappingFactory();
        my $gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        self.setGameKey_1($gameKeyFactory.jf_NONE);
        self.setGameKey_1($gameKeyFactory.jf_UP);
        self.setGameKey_1($gameKeyFactory.jf_DOWN);
        self.setGameKey_1($gameKeyFactory.jf_LEFT);
        self.setGameKey_1($gameKeyFactory.jf_RIGHT);
        self.setGameKey_1($gameKeyFactory.jf_KEY_POUND);
        self.setGameKey_1($gameKeyFactory.jf_KEY_STAR);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM0);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM1);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM2);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM3);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM4);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM5);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM6);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM7);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM8);
        self.setGameKey_1($gameKeyFactory.jf_KEY_NUM9);
        self.setGameKey_1($gameKeyFactory.jf_GAME_A);
        self.setGameKey_1($gameKeyFactory.jf_GAME_B);
        self.setGameKey_1($gameKeyFactory.jf_GAME_C);
        self.setGameKey_1($gameKeyFactory.jf_GAME_D);
        self.setGameKey_1($gameKeyFactory.jf_FIRE);
        self.setGameKey_1($gameKeyFactory.jf_LEVEL_DOWN);
        self.setGameKey_1($gameKeyFactory.jf_LEVEL_UP);
        self;
    }
    method getGameKey_1($key is copy) {
        return $!jf_intKeyToGameKey[$key];
    }
    method setGameKey_1($gameKey is copy) {
        $!jf_intKeyToGameKey[$gameKey.getId_0()] = $gameKey;
    }
}


JR.register('org::allbinary::game::input::GameKeyMappingFactory', org::allbinary::game::input::GameKeyMappingFactory);

