# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameKeyFactory;
my $jsf_GameKeyFactory__instance = Any;

class org::allbinary::game::input::GameKeyFactory is java::lang::Object {
    has $.jf_NONE is rw = Any;
    has $.jf_UP is rw = Any;
    has $.jf_DOWN is rw = Any;
    has $.jf_LEFT is rw = Any;
    has $.jf_RIGHT is rw = Any;
    has $.jf_KEY_POUND is rw = Any;
    has $.jf_KEY_STAR is rw = Any;
    has $.jf_KEY_NUM0 is rw = Any;
    has $.jf_KEY_NUM1 is rw = Any;
    has $.jf_KEY_NUM2 is rw = Any;
    has $.jf_KEY_NUM3 is rw = Any;
    has $.jf_KEY_NUM4 is rw = Any;
    has $.jf_KEY_NUM5 is rw = Any;
    has $.jf_KEY_NUM6 is rw = Any;
    has $.jf_KEY_NUM7 is rw = Any;
    has $.jf_KEY_NUM8 is rw = Any;
    has $.jf_KEY_NUM9 is rw = Any;
    has $.jf_GAME_A is rw = Any;
    has $.jf_GAME_B is rw = Any;
    has $.jf_GAME_C is rw = Any;
    has $.jf_GAME_D is rw = Any;
    has $.jf_FIRE is rw = Any;
    has $.jf_LEVEL_DOWN is rw = Any;
    has $.jf_LEVEL_UP is rw = Any;

    submethod TWEAK() { $jci_GameKeyFactory or org::allbinary::game::input::GameKeyFactory.jclinit; }

    method jclinit() {
        return if $jci_GameKeyFactory;
        $jci_GameKeyFactory = True;
        $jsf_GameKeyFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameKeyFactory or org::allbinary::game::input::GameKeyFactory.jclinit; $jsf_GameKeyFactory__instance }

    method initFields_GameKeyFactory() {
        $!jf_NONE = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.i32(JR.c('org::allbinary::game::input::InputFactory').getInstance_0().jf_MAX - 1), 'None');
        $!jf_UP = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_UP, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_UP);
        $!jf_DOWN = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_DOWN);
        $!jf_LEFT = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_LEFT);
        $!jf_RIGHT = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_RIGHT);
        $!jf_KEY_POUND = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_POUND, 'POUND');
        $!jf_KEY_STAR = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_STAR, 'STAR');
        $!jf_KEY_NUM0 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_KEY_NUM1 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE);
        $!jf_KEY_NUM2 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM2, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_TWO);
        $!jf_KEY_NUM3 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM3, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_THREE);
        $!jf_KEY_NUM4 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM4, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FOUR);
        $!jf_KEY_NUM5 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM5, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FIVE);
        $!jf_KEY_NUM6 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM6, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SIX);
        $!jf_KEY_NUM7 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SEVEN);
        $!jf_KEY_NUM8 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM8, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_EIGHT);
        $!jf_KEY_NUM9 = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_NINE);
        $!jf_GAME_A = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_GAME_A, 'Game A');
        $!jf_GAME_B = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_GAME_B, 'Game B');
        $!jf_GAME_C = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_GAME_C, 'Game C');
        $!jf_GAME_D = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_GAME_D, 'Game D');
        $!jf_FIRE = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.c('javax::microedition::lcdui::Canvas').jsget_FIRE, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FIRE);
        $!jf_LEVEL_DOWN = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.arith('PLUS', JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9, 1), 'Cheat Level Up');
        $!jf_LEVEL_UP = JR.c('org::allbinary::game::input::GameKey').new.jinit_GameKey_2(JR.arith('PLUS', JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9, 2), 'Cheat Level Down');
        self;
    }

    method jinit_GameKeyFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameKeyFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameKeyFactory or org::allbinary::game::input::GameKeyFactory.jclinit;
        if ((JR.same($jsf_GameKeyFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameKeyFactory__instance = JR.c('org::allbinary::game::input::GameKeyFactory').new.jinit_GameKeyFactory_0();
        }
        return $jsf_GameKeyFactory__instance;
    }
}


JR.register('org::allbinary::game::input::GameKeyFactory', org::allbinary::game::input::GameKeyFactory);

