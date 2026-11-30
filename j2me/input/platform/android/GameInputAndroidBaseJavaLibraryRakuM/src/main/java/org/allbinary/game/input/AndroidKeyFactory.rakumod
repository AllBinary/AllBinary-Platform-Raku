# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::ActivityFractureUtil;
my $jci_AndroidKeyFactory;

class org::allbinary::game::input::AndroidKeyFactory is org::allbinary::android::ActivityFractureUtil {
    has $.jf_logUtil is rw = Any;
    has $.jf_UNKNOWN is rw = Any;
    has $.jf_KEYCODE_BUTTON_L1 is rw = Any;
    has $.jf_KEYCODE_BUTTON_R1 is rw = Any;
    has $.jf_KEYCODE_BUTTON_THUMBR is rw = Any;
    has $.jf_KEYCODE_BUTTON_THUMBL is rw = Any;
    has $.jf_KEYCODE_BUTTON_START is rw = Any;
    has $.jf_KEYCODE_BUTTON_MODE is rw = Any;
    has $.jf_KEYCODE_BUTTON_B is rw = Any;
    has $.jf_KEYCODE_BUTTON_A is rw = Any;
    has $.jf_KEYCODE_BUTTON_X is rw = Any;
    has $.jf_KEYCODE_BUTTON_Y is rw = Any;
    has $.jf_KEYCODE_BUTTON_L2 is rw = Any;
    has $.jf_KEYCODE_BUTTON_R2 is rw = Any;
    has $.jf_KEYCODE_BUTTON_SELECT is rw = Any;
    has $.jf_KEYCODE_BUTTON_C is rw = Any;
    has $.jf_KEYCODE_BUTTON_Z is rw = Any;
    has $.jf_KEYCODE_BUTTON_1 is rw = Any;
    has $.jf_KEYCODE_BUTTON_10 is rw = Any;
    has $.jf_KEYCODE_BUTTON_11 is rw = Any;
    has $.jf_KEYCODE_BUTTON_12 is rw = Any;
    has $.jf_KEYCODE_BUTTON_13 is rw = Any;
    has $.jf_KEYCODE_BUTTON_14 is rw = Any;
    has $.jf_KEYCODE_BUTTON_15 is rw = Any;
    has $.jf_KEYCODE_BUTTON_16 is rw = Any;
    has $.jf_KEYCODE_BUTTON_2 is rw = Any;
    has $.jf_KEYCODE_BUTTON_3 is rw = Any;
    has $.jf_KEYCODE_BUTTON_4 is rw = Any;
    has $.jf_KEYCODE_BUTTON_5 is rw = Any;
    has $.jf_KEYCODE_BUTTON_6 is rw = Any;
    has $.jf_KEYCODE_BUTTON_7 is rw = Any;
    has $.jf_KEYCODE_BUTTON_8 is rw = Any;
    has $.jf_KEYCODE_BUTTON_9 is rw = Any;
    has $.jf_SOFT_LEFT is rw = Any;
    has $.jf_SOFT_RIGHT is rw = Any;
    has $.jf_HOME is rw = Any;
    has $.jf_BACK is rw = Any;
    has $.jf_CALL is rw = Any;
    has $.jf_ENDCALL is rw = Any;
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
    has $.jf_STAR is rw = Any;
    has $.jf_POUND is rw = Any;
    has $.jf_DPAD_UP is rw = Any;
    has $.jf_DPAD_DOWN is rw = Any;
    has $.jf_DPAD_LEFT is rw = Any;
    has $.jf_DPAD_RIGHT is rw = Any;
    has $.jf_DPAD_CENTER is rw = Any;
    has $.jf_VOLUME_UP is rw = Any;
    has $.jf_VOLUME_DOWN is rw = Any;
    has $.jf_POWER is rw = Any;
    has $.jf_CAMERA is rw = Any;
    has $.jf_CLEAR is rw = Any;
    has $.jf_A is rw = Any;
    has $.jf_B is rw = Any;
    has $.jf_C is rw = Any;
    has $.jf_D is rw = Any;
    has $.jf_E is rw = Any;
    has $.jf_F is rw = Any;
    has $.jf_G is rw = Any;
    has $.jf_H is rw = Any;
    has $.jf_I is rw = Any;
    has $.jf_J is rw = Any;
    has $.jf_K is rw = Any;
    has $.jf_L is rw = Any;
    has $.jf_M is rw = Any;
    has $.jf_N is rw = Any;
    has $.jf_O is rw = Any;
    has $.jf_P is rw = Any;
    has $.jf_Q is rw = Any;
    has $.jf_R is rw = Any;
    has $.jf_S is rw = Any;
    has $.jf_T is rw = Any;
    has $.jf_U is rw = Any;
    has $.jf_V is rw = Any;
    has $.jf_W is rw = Any;
    has $.jf_X is rw = Any;
    has $.jf_Y is rw = Any;
    has $.jf_Z is rw = Any;
    has $.jf_COMMA is rw = Any;
    has $.jf_PERIOD is rw = Any;
    has $.jf_ALT_LEFT is rw = Any;
    has $.jf_ALT_RIGHT is rw = Any;
    has $.jf_SHIFT_LEFT is rw = Any;
    has $.jf_SHIFT_RIGHT is rw = Any;
    has $.jf_TAB is rw = Any;
    has $.jf_SPACE is rw = Any;
    has $.jf_SYM is rw = Any;
    has $.jf_EXPLORER is rw = Any;
    has $.jf_ENVELOPE is rw = Any;
    has $.jf_ENTER is rw = Any;
    has $.jf_DEL is rw = Any;
    has $.jf_GRAVE is rw = Any;
    has $.jf_MINUS is rw = Any;
    has $.jf_EQUALS is rw = Any;
    has $.jf_LEFT_BRACKET is rw = Any;
    has $.jf_RIGHT_BRACKET is rw = Any;
    has $.jf_BACKSLASH is rw = Any;
    has $.jf_SEMICOLON is rw = Any;
    has $.jf_APOSTROPHE is rw = Any;
    has $.jf_SLASH is rw = Any;
    has $.jf_AT is rw = Any;
    has $.jf_NUM is rw = Any;
    has $.jf_HEADSETHOOK is rw = Any;
    has $.jf_FOCUS is rw = Any;
    has $.jf_PLUS is rw = Any;
    has $.jf_MENU is rw = Any;
    has $.jf_NOTIFICATION is rw = Any;
    has $.jf_SEARCH is rw = Any;

    submethod TWEAK() { $jci_AndroidKeyFactory or org::allbinary::game::input::AndroidKeyFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidKeyFactory;
        $jci_AndroidKeyFactory = True;
        org::allbinary::android::ActivityFractureUtil.jclinit;
    }

    method initFields_AndroidKeyFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_UNKNOWN = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_UNKNOWN, 'UNKNOWN');
        $!jf_KEYCODE_BUTTON_L1 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_R1 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_THUMBR = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_THUMBL = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_START = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_MODE = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_B = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_A = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_X = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_Y = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_L2 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_R2 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_SELECT = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_C = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_Z = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_1 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_10 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_11 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_12 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_13 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_14 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_15 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_16 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_2 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_3 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_4 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_5 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_6 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_7 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_8 = $!jf_UNKNOWN;
        $!jf_KEYCODE_BUTTON_9 = $!jf_UNKNOWN;
        $!jf_SOFT_LEFT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SOFT_LEFT, 'SOFT_LEFT');
        $!jf_SOFT_RIGHT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SOFT_RIGHT, 'SOFT_RIGHT');
        $!jf_HOME = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_HOME, 'HOME');
        $!jf_BACK = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BACK, 'BACK');
        $!jf_CALL = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_CALL, 'CALL');
        $!jf_ENDCALL = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_ENDCALL, 'ENDCALL');
        $!jf_ZERO = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_0, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
        $!jf_ONE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_1, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ONE);
        $!jf_TWO = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_2, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_TWO);
        $!jf_THREE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_3, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_THREE);
        $!jf_FOUR = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_4, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FOUR);
        $!jf_FIVE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_5, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_FIVE);
        $!jf_SIX = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_6, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SIX);
        $!jf_SEVEN = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_7, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_SEVEN);
        $!jf_EIGHT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_8, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_EIGHT);
        $!jf_NINE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_9, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_NINE);
        $!jf_STAR = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_STAR, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_STAR);
        $!jf_POUND = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_POUND, JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_POUND);
        $!jf_DPAD_UP = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DPAD_UP, 'UP');
        $!jf_DPAD_DOWN = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DPAD_DOWN, 'DOWN');
        $!jf_DPAD_LEFT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DPAD_LEFT, 'LEFT');
        $!jf_DPAD_RIGHT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DPAD_RIGHT, 'RIGHT');
        $!jf_DPAD_CENTER = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DPAD_CENTER, 'CENTER');
        $!jf_VOLUME_UP = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_VOLUME_UP, 'VOLUME_UP');
        $!jf_VOLUME_DOWN = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_VOLUME_DOWN, 'VOLUME_DOWN');
        $!jf_POWER = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_POWER, 'POWER');
        $!jf_CAMERA = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_CAMERA, 'CAMERA');
        $!jf_CLEAR = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_CLEAR, 'CLEAR');
        $!jf_A = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_A, 'A');
        $!jf_B = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_B, 'B');
        $!jf_C = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_C, 'C');
        $!jf_D = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_D, 'D');
        $!jf_E = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_E, 'E');
        $!jf_F = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_F, 'F');
        $!jf_G = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_G, 'G');
        $!jf_H = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_H, 'H');
        $!jf_I = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_I, 'I');
        $!jf_J = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_J, 'J');
        $!jf_K = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_K, 'K');
        $!jf_L = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_L, 'L');
        $!jf_M = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_M, 'M');
        $!jf_N = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_N, 'N');
        $!jf_O = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_O, 'O');
        $!jf_P = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_P, 'P');
        $!jf_Q = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_Q, 'Q');
        $!jf_R = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_R, 'R');
        $!jf_S = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_S, 'S');
        $!jf_T = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_T, 'T');
        $!jf_U = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_U, 'U');
        $!jf_V = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_V, 'V');
        $!jf_W = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_W, 'W');
        $!jf_X = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_X, 'X');
        $!jf_Y = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_Y, 'Y');
        $!jf_Z = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_Z, 'Z');
        $!jf_COMMA = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_COMMA, 'COMMA');
        $!jf_PERIOD = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_PERIOD, JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        $!jf_ALT_LEFT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_ALT_LEFT, 'ALT_LEFT');
        $!jf_ALT_RIGHT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_ALT_RIGHT, 'ALT_RIGHT');
        $!jf_SHIFT_LEFT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SHIFT_LEFT, 'SHIFT_LEFT');
        $!jf_SHIFT_RIGHT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SHIFT_RIGHT, 'SHIFT_RIGHT');
        $!jf_TAB = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_TAB, 'TAB');
        $!jf_SPACE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SPACE, 'SPACE');
        $!jf_SYM = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SYM, 'SYM');
        $!jf_EXPLORER = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_EXPLORER, 'EXPLORER');
        $!jf_ENVELOPE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_ENVELOPE, 'ENVELOPE');
        $!jf_ENTER = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_ENTER, 'ENTER');
        $!jf_DEL = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_DEL, 'DEL');
        $!jf_GRAVE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_GRAVE, 'GRAVE');
        $!jf_MINUS = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_MINUS, 'MINUS');
        $!jf_EQUALS = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_EQUALS, 'EQUALS');
        $!jf_LEFT_BRACKET = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_LEFT_BRACKET, 'LEFT_BRACKET');
        $!jf_RIGHT_BRACKET = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_RIGHT_BRACKET, 'RIGHT_BRACKET');
        $!jf_BACKSLASH = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BACKSLASH, 'BACKSLASH');
        $!jf_SEMICOLON = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SEMICOLON, 'SEMICOLON');
        $!jf_APOSTROPHE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_APOSTROPHE, 'APOSTROPHE');
        $!jf_SLASH = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SLASH, 'SLASH');
        $!jf_AT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_AT, 'AT');
        $!jf_NUM = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_NUM, 'NUM');
        $!jf_HEADSETHOOK = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_HEADSETHOOK, 'HEADSETHOOK');
        $!jf_FOCUS = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_FOCUS, 'FOCUS');
        $!jf_PLUS = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_PLUS, 'PLUS');
        $!jf_MENU = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_MENU, 'MENU');
        $!jf_NOTIFICATION = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_NOTIFICATION, 'NOTIFICATION');
        $!jf_SEARCH = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_SEARCH, 'SEARCH');
        self;
    }

    method jinit_AndroidKeyFactory_0() {
        self.jinit_ActivityFractureUtil_0();
        self.initFields_AndroidKeyFactory();
        self;
    }
    method init_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3('Start/End', self, $commonStrings.jf_INIT);
    }
    method isSubmission_1($input is copy) {
        if ((JR.same($input, $!jf_ENTER))) {
            return True;
        } elsif ((JR.same($input, $!jf_DPAD_CENTER))) {
            return True;
        }
        return False;
    }
    method isDelete_1($input is copy) {
        return False;
    }
    method isBackSpace_1($input is copy) {
        if ((JR.same($input, $!jf_DEL))) {
            return True;
        }
        return False;
    }
    method isLeft_1($input is copy) {
        if ((JR.same($input, $!jf_DPAD_LEFT))) {
            return True;
        }
        return False;
    }
    method isRight_1($input is copy) {
        if ((JR.same($input, $!jf_DPAD_RIGHT))) {
            return True;
        }
        return False;
    }
    method isUp_1($input is copy) {
        if ((JR.same($input, $!jf_DPAD_UP))) {
            return True;
        }
        return False;
    }
    method isDown_1($input is copy) {
        if ((JR.same($input, $!jf_DPAD_DOWN))) {
            return True;
        }
        return False;
    }
    method isEnter_1($input is copy) {
        if ((JR.same($input, $!jf_DPAD_CENTER))) {
            return True;
        } elsif ((JR.same($input, $!jf_ENTER))) {
            return True;
        } elsif ((JR.same($input, $!jf_CALL))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::input::AndroidKeyFactory', org::allbinary::game::input::AndroidKeyFactory);

