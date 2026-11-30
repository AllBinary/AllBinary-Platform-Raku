# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeyUtil;

class org::allbinary::input::KeyUtil is java::lang::Object {

    submethod TWEAK() { $jci_KeyUtil or org::allbinary::input::KeyUtil.jclinit; }

    method jclinit() {
        return if $jci_KeyUtil;
        $jci_KeyUtil = True;
    }

    method initFields_KeyUtil() {
        self;
    }
    method jinit_KeyUtil_0() {
        self.jinit_Object_0();
        self.initFields_KeyUtil();
        self;
    }
    method isNormallyDisplayed_1($keyCode is copy) {
        $jci_KeyUtil or org::allbinary::input::KeyUtil.jclinit;
        {
            my $jswN69704 = $keyCode;
            my $jsfN69704 = False;
            my $jsdN69704 = !(($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SPACE) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_COMMA) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_MINUS) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_PERIOD) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SLASH) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_0) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_1) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_2) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_3) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_4) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_5) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_6) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_7) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_8) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_9) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SEMICOLON) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_EQUALS) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_A) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_B) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_C) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_D) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_E) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_F) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_G) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_H) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_I) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_J) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_K) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_L) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_M) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_N) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_O) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_P) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Q) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_R) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_S) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_T) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_U) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_V) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_W) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_X) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Y) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Z) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_OPEN_BRACKET) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_BACK_SLASH) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_CLOSE_BRACKET) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD0) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD1) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD2) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD3) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD4) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD5) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD6) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD7) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD8) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD9) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_MULTIPLY) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_ADD) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SEPARATER) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SUBTRACT) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_DECIMAL) || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_DIVIDE));
            repeat {
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SPACE)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_COMMA)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_MINUS)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_PERIOD)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SLASH)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_0)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_1)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_2)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_3)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_4)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_5)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_6)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_7)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_8)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_9)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SEMICOLON)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_EQUALS)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_A)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_B)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_C)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_D)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_E)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_F)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_G)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_H)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_I)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_J)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_K)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_L)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_M)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_N)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_O)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_P)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Q)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_R)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_S)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_T)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_U)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_V)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_W)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_X)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Y)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_Z)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_OPEN_BRACKET)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_BACK_SLASH)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_CLOSE_BRACKET)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD0)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD1)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD2)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD3)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD4)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD5)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD6)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD7)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD8)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD9)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_MULTIPLY)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_ADD)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SEPARATER)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_SUBTRACT)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_DECIMAL)) {
                $jsfN69704 = True;
            }
            if ($jsfN69704 || ($jswN69704 == JR.c('java::awt::event::KeyEvent').jsget_VK_DIVIDE)) {
                $jsfN69704 = True;
                return True;
            }
            if ($jsfN69704 || $jsdN69704) {
                $jsfN69704 = True;
                return False;
            }
            } while (False);
        }
    }
}


JR.register('org::allbinary::input::KeyUtil', org::allbinary::input::KeyUtil);

