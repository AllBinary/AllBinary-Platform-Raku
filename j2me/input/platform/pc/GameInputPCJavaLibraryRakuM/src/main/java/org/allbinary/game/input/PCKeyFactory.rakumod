# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_PCKeyFactory;
my $jsf_PCKeyFactory__SINGLETON = Any;

class org::allbinary::game::input::PCKeyFactory is java::lang::Object {
    has $.jf_keyEventWrapper is rw = Any;
    has $.jf_UNKNOWN is rw = Any;
    has $.jf_ENTER is rw = Any;
    has $.jf__A is rw = Any;
    has $.jf__B is rw = Any;
    has $.jf__C is rw = Any;
    has $.jf__D is rw = Any;
    has $.jf__E is rw = Any;
    has $.jf__F is rw = Any;
    has $.jf__G is rw = Any;
    has $.jf__H is rw = Any;
    has $.jf__I is rw = Any;
    has $.jf__J is rw = Any;
    has $.jf__K is rw = Any;
    has $.jf__L is rw = Any;
    has $.jf__M is rw = Any;
    has $.jf__N is rw = Any;
    has $.jf__O is rw = Any;
    has $.jf__P is rw = Any;
    has $.jf__Q is rw = Any;
    has $.jf__R is rw = Any;
    has $.jf__S is rw = Any;
    has $.jf__T is rw = Any;
    has $.jf__U is rw = Any;
    has $.jf__V is rw = Any;
    has $.jf__W is rw = Any;
    has $.jf__X is rw = Any;
    has $.jf__Y is rw = Any;
    has $.jf__Z is rw = Any;
    has $.jf_a is rw = Any;
    has $.jf_b is rw = Any;
    has $.jf_c is rw = Any;
    has $.jf_d is rw = Any;
    has $.jf_e is rw = Any;
    has $.jf_f is rw = Any;
    has $.jf_g is rw = Any;
    has $.jf_h is rw = Any;
    has $.jf_i is rw = Any;
    has $.jf_j is rw = Any;
    has $.jf_k is rw = Any;
    has $.jf_l is rw = Any;
    has $.jf_m is rw = Any;
    has $.jf_n is rw = Any;
    has $.jf_o is rw = Any;
    has $.jf_p is rw = Any;
    has $.jf_q is rw = Any;
    has $.jf_r is rw = Any;
    has $.jf_s is rw = Any;
    has $.jf_t is rw = Any;
    has $.jf_u is rw = Any;
    has $.jf_v is rw = Any;
    has $.jf_w is rw = Any;
    has $.jf_x is rw = Any;
    has $.jf_y is rw = Any;
    has $.jf_z is rw = Any;
    has $.jf_ZERO is rw = Any;
    has $.jf_ONE is rw = Any;
    has $.jf_TWO is rw = Any;
    has $.jf_THREE is rw = Any;
    has $.jf_FOUR is rw = Any;
    has $.jf_FIVE is rw = Any;
    has $.jf_SIX is rw = Any;
    has $.jf_SEVEN is rw = Any;
    has $.jf_EIGHT is rw = Any;
    has $.jf_NINE is rw = Any;
    has $.jf_DPAD_UP is rw = Any;
    has $.jf_DPAD_DOWN is rw = Any;
    has $.jf_DPAD_LEFT is rw = Any;
    has $.jf_DPAD_RIGHT is rw = Any;
    has $.jf_DPAD_UP2 is rw = Any;
    has $.jf_DPAD_DOWN2 is rw = Any;
    has $.jf_DPAD_LEFT2 is rw = Any;
    has $.jf_DPAD_RIGHT2 is rw = Any;
    has $.jf_COMMA is rw = Any;
    has $.jf_SPACE is rw = Any;
    has $.jf_DEL is rw = Any;
    has $.jf_STAR is rw = Any;
    has $.jf_QUESTION is rw = Any;
    has $.jf_PERIOD is rw = Any;
    has $.jf_ESCAPE is rw = Any;
    has $.jf_BACK_SPACE is rw = Any;

    submethod TWEAK() { $jci_PCKeyFactory or org::allbinary::game::input::PCKeyFactory.jclinit; }

    method jclinit() {
        return if $jci_PCKeyFactory;
        $jci_PCKeyFactory = True;
        $jsf_PCKeyFactory__SINGLETON = JR.c('org::allbinary::game::input::PCKeyFactory').new.jinit_PCKeyFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_PCKeyFactory or org::allbinary::game::input::PCKeyFactory.jclinit; $jsf_PCKeyFactory__SINGLETON }

    method initFields_PCKeyFactory() {
        $!jf_keyEventWrapper = JR.c('org::allbinary::game::input::ABKeyEventWrapper').getInstance_0();
        $!jf_UNKNOWN = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_UNDEFINED, 'UNKNOWN');
        $!jf_ENTER = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(5, 'Enter');
        $!jf__A = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_A, 'A');
        $!jf__B = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_B, 'B');
        $!jf__C = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_C, 'C');
        $!jf__D = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_D, 'D');
        $!jf__E = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_E, 'E');
        $!jf__F = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_F, 'F');
        $!jf__G = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_G, 'G');
        $!jf__H = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_H, 'H');
        $!jf__I = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_I, 'I');
        $!jf__J = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_J, 'J');
        $!jf__K = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_K, 'K');
        $!jf__L = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_L, 'L');
        $!jf__M = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_M, 'M');
        $!jf__N = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_N, 'N');
        $!jf__O = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_O, 'O');
        $!jf__P = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_P, 'P');
        $!jf__Q = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_Q, 'Q');
        $!jf__R = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_R, 'R');
        $!jf__S = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_S, 'S');
        $!jf__T = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_T, 'T');
        $!jf__U = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_U, 'U');
        $!jf__V = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_V, 'V');
        $!jf__W = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_W, 'W');
        $!jf__X = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_X, 'X');
        $!jf__Y = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_Y, 'Y');
        $!jf__Z = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_Z, 'Z');
        $!jf_a = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(97, 'a');
        $!jf_b = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(98, 'b');
        $!jf_c = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(99, 'c');
        $!jf_d = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(100, 'd');
        $!jf_e = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(101, 'e');
        $!jf_f = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(102, 'f');
        $!jf_g = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(103, 'g');
        $!jf_h = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(104, 'h');
        $!jf_i = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(105, 'i');
        $!jf_j = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(106, 'j');
        $!jf_k = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(107, 'k');
        $!jf_l = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(108, 'l');
        $!jf_m = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(109, 'm');
        $!jf_n = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(110, 'n');
        $!jf_o = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(111, 'o');
        $!jf_p = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(112, 'p');
        $!jf_q = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(113, 'q');
        $!jf_r = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(114, 'r');
        $!jf_s = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(115, 's');
        $!jf_t = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(116, 't');
        $!jf_u = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(117, 'u');
        $!jf_v = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(118, 'v');
        $!jf_w = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(119, 'w');
        $!jf_x = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(120, JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_X);
        $!jf_y = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(121, JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_Y);
        $!jf_z = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(122, 'z');
        $!jf_ZERO = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_0, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_ONE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_1, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE);
        $!jf_TWO = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_2, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_TWO);
        $!jf_THREE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_3, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_THREE);
        $!jf_FOUR = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_4, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FOUR);
        $!jf_FIVE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_5, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FIVE);
        $!jf_SIX = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_6, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SIX);
        $!jf_SEVEN = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_7, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SEVEN);
        $!jf_EIGHT = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_8, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_EIGHT);
        $!jf_NINE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_9, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_NINE);
        $!jf_DPAD_UP = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_UP, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_UP);
        $!jf_DPAD_DOWN = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_DOWN, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_DOWN);
        $!jf_DPAD_LEFT = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_LEFT, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_LEFT);
        $!jf_DPAD_RIGHT = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_RIGHT, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_RIGHT);
        $!jf_DPAD_UP2 = $!jf_DPAD_UP;
        $!jf_DPAD_DOWN2 = $!jf_DPAD_DOWN;
        $!jf_DPAD_LEFT2 = $!jf_DPAD_LEFT;
        $!jf_DPAD_RIGHT2 = $!jf_DPAD_RIGHT;
        $!jf_COMMA = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_COMMA, 'COMMA');
        $!jf_SPACE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_SPACE, 'SPACE');
        $!jf_DEL = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_DELETE, 'DEL');
        $!jf_STAR = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(42, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_STAR);
        $!jf_QUESTION = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2(47, '?');
        $!jf_PERIOD = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_PERIOD, JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD);
        $!jf_ESCAPE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_ESCAPE, 'Esc');
        $!jf_BACK_SPACE = JR.c('org::allbinary::game::input::PCGameKey').new.jinit_PCGameKey_2($!jf_keyEventWrapper.jf_VK_BACK_SPACE, 'Backspace');
        self;
    }

    method jinit_PCKeyFactory_0() {
        self.jinit_Object_0();
        self.initFields_PCKeyFactory();
        self;
    }
    method getInstance_0() {
        $jci_PCKeyFactory or org::allbinary::game::input::PCKeyFactory.jclinit;
        return $jsf_PCKeyFactory__SINGLETON;
    }
    method isSubmission_1($input is copy) {
        if ((JR.same($input, $!jf_ENTER))) {
            return True;
        }
        return False;
    }
    method isDelete_1($input is copy) {
        if ((JR.same($input, $!jf_DEL))) {
            return True;
        }
        return False;
    }
    method isBackSpace_1($input is copy) {
        if ((JR.same($input, $!jf_BACK_SPACE))) {
            return True;
        }
        return False;
    }
    method isUp_1($input is copy) {
        if (((JR.same($input, $!jf_DPAD_UP)) || (JR.same($input, $!jf_DPAD_UP2)))) {
            return True;
        }
        return False;
    }
    method isDown_1($input is copy) {
        if (((JR.same($input, $!jf_DPAD_DOWN)) || (JR.same($input, $!jf_DPAD_DOWN2)))) {
            return True;
        }
        return False;
    }
    method isLeft_1($input is copy) {
        if (((JR.same($input, $!jf_DPAD_LEFT)) || (JR.same($input, $!jf_DPAD_LEFT2)))) {
            return True;
        }
        return False;
    }
    method isRight_1($input is copy) {
        if (((JR.same($input, $!jf_DPAD_RIGHT)) || (JR.same($input, $!jf_DPAD_RIGHT2)))) {
            return True;
        }
        return False;
    }
    method isEnter_1($input is copy) {
        if ((JR.same($input, $!jf_ENTER))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::input::PCKeyFactory', org::allbinary::game::input::PCKeyFactory);

