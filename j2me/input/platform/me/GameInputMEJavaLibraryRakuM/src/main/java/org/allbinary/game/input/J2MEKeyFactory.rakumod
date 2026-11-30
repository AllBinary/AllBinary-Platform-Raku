# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_J2MEKeyFactory;
my $jsf_J2MEKeyFactory__instance = Any;

class org::allbinary::game::input::J2MEKeyFactory is java::lang::Object {
    has $.jf_gameKeyFactory is rw = Any;

    submethod TWEAK() { $jci_J2MEKeyFactory or org::allbinary::game::input::J2MEKeyFactory.jclinit; }

    method jclinit() {
        return if $jci_J2MEKeyFactory;
        $jci_J2MEKeyFactory = True;
        $jsf_J2MEKeyFactory__instance = JR.c('org::allbinary::game::input::J2MEKeyFactory').new.jinit_J2MEKeyFactory_0();
    }
    method jsget_instance() is rw { $jci_J2MEKeyFactory or org::allbinary::game::input::J2MEKeyFactory.jclinit; $jsf_J2MEKeyFactory__instance }

    method initFields_J2MEKeyFactory() {
        $!jf_gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_J2MEKeyFactory or org::allbinary::game::input::J2MEKeyFactory.jclinit;
        return $jsf_J2MEKeyFactory__instance;
    }
    method jinit_J2MEKeyFactory_0() {
        self.jinit_Object_0();
        self.initFields_J2MEKeyFactory();
        self;
    }
    method init_0() {
        my $gameKeyArray = [$!jf_gameKeyFactory.jf_DOWN, $!jf_gameKeyFactory.jf_FIRE, $!jf_gameKeyFactory.jf_GAME_A, $!jf_gameKeyFactory.jf_GAME_B, $!jf_gameKeyFactory.jf_GAME_C, $!jf_gameKeyFactory.jf_GAME_D, $!jf_gameKeyFactory.jf_KEY_NUM0, $!jf_gameKeyFactory.jf_KEY_NUM1, $!jf_gameKeyFactory.jf_KEY_NUM2, $!jf_gameKeyFactory.jf_KEY_NUM3, $!jf_gameKeyFactory.jf_KEY_NUM4, $!jf_gameKeyFactory.jf_KEY_NUM5, $!jf_gameKeyFactory.jf_KEY_NUM6, $!jf_gameKeyFactory.jf_KEY_NUM7, $!jf_gameKeyFactory.jf_KEY_NUM8, $!jf_gameKeyFactory.jf_KEY_NUM9, $!jf_gameKeyFactory.jf_KEY_POUND, $!jf_gameKeyFactory.jf_KEY_STAR, $!jf_gameKeyFactory.jf_LEFT, $!jf_gameKeyFactory.jf_LEVEL_DOWN, $!jf_gameKeyFactory.jf_LEVEL_UP, $!jf_gameKeyFactory.jf_NONE, $!jf_gameKeyFactory.jf_RIGHT, $!jf_gameKeyFactory.jf_UP,];
        my $inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        {
            my $index = $gameKeyArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $inputFactory.add_2($gameKeyArray[$index].getId_0(), $gameKeyArray[$index]);
        }
        }
    }
    method isSubmission_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_FIRE))) {
            return True;
        }
        return False;
    }
    method isDelete_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_GAME_D))) {
            return True;
        }
        return False;
    }
    method isBackSpace_1($input is copy) {
        return False;
    }
    method isUp_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_UP))) {
            return True;
        }
        return False;
    }
    method isDown_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_DOWN))) {
            return True;
        }
        return False;
    }
    method isLeft_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_LEFT))) {
            return True;
        }
        return False;
    }
    method isRight_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_RIGHT))) {
            return True;
        }
        return False;
    }
    method isEnter_1($input is copy) {
        if ((JR.same($input, $!jf_gameKeyFactory.jf_FIRE))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::input::J2MEKeyFactory', org::allbinary::game::input::J2MEKeyFactory);

