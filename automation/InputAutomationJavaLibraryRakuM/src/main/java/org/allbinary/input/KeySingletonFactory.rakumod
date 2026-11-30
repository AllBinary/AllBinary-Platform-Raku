# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_KeySingletonFactory;
my $jsf_KeySingletonFactory__keyStringHashtable = Any;
my $jsf_KeySingletonFactory__keyArray = Any;

class org::allbinary::input::KeySingletonFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_KeySingletonFactory;
        $jci_KeySingletonFactory = True;
        $jsf_KeySingletonFactory__keyStringHashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $jsf_KeySingletonFactory__keyArray = [JR.c('java::awt::event::KeyEvent').jsget_VK_0, JR.c('java::awt::event::KeyEvent').jsget_VK_1, JR.c('java::awt::event::KeyEvent').jsget_VK_2, JR.c('java::awt::event::KeyEvent').jsget_VK_3, JR.c('java::awt::event::KeyEvent').jsget_VK_4, JR.c('java::awt::event::KeyEvent').jsget_VK_5, JR.c('java::awt::event::KeyEvent').jsget_VK_6, JR.c('java::awt::event::KeyEvent').jsget_VK_7, JR.c('java::awt::event::KeyEvent').jsget_VK_8, JR.c('java::awt::event::KeyEvent').jsget_VK_9, JR.c('java::awt::event::KeyEvent').jsget_VK_A, JR.c('java::awt::event::KeyEvent').jsget_VK_B, JR.c('java::awt::event::KeyEvent').jsget_VK_C, JR.c('java::awt::event::KeyEvent').jsget_VK_D, JR.c('java::awt::event::KeyEvent').jsget_VK_E, JR.c('java::awt::event::KeyEvent').jsget_VK_F, JR.c('java::awt::event::KeyEvent').jsget_VK_G, JR.c('java::awt::event::KeyEvent').jsget_VK_H, JR.c('java::awt::event::KeyEvent').jsget_VK_I, JR.c('java::awt::event::KeyEvent').jsget_VK_J, JR.c('java::awt::event::KeyEvent').jsget_VK_K, JR.c('java::awt::event::KeyEvent').jsget_VK_L, JR.c('java::awt::event::KeyEvent').jsget_VK_M, JR.c('java::awt::event::KeyEvent').jsget_VK_N, JR.c('java::awt::event::KeyEvent').jsget_VK_O, JR.c('java::awt::event::KeyEvent').jsget_VK_Q, JR.c('java::awt::event::KeyEvent').jsget_VK_R, JR.c('java::awt::event::KeyEvent').jsget_VK_S, JR.c('java::awt::event::KeyEvent').jsget_VK_T, JR.c('java::awt::event::KeyEvent').jsget_VK_U, JR.c('java::awt::event::KeyEvent').jsget_VK_V, JR.c('java::awt::event::KeyEvent').jsget_VK_W, JR.c('java::awt::event::KeyEvent').jsget_VK_X, JR.c('java::awt::event::KeyEvent').jsget_VK_Y, JR.c('java::awt::event::KeyEvent').jsget_VK_Z, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD0, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD1, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD2, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD3, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD4, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD5, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD6, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD7, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD8, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMPAD9, JR.c('java::awt::event::KeyEvent').jsget_VK_NUM_LOCK, JR.c('java::awt::event::KeyEvent').jsget_VK_F1, JR.c('java::awt::event::KeyEvent').jsget_VK_F2, JR.c('java::awt::event::KeyEvent').jsget_VK_F3, JR.c('java::awt::event::KeyEvent').jsget_VK_F4, JR.c('java::awt::event::KeyEvent').jsget_VK_F5, JR.c('java::awt::event::KeyEvent').jsget_VK_F6, JR.c('java::awt::event::KeyEvent').jsget_VK_F7, JR.c('java::awt::event::KeyEvent').jsget_VK_F8, JR.c('java::awt::event::KeyEvent').jsget_VK_F9, JR.c('java::awt::event::KeyEvent').jsget_VK_F10, JR.c('java::awt::event::KeyEvent').jsget_VK_F11, JR.c('java::awt::event::KeyEvent').jsget_VK_F12, JR.c('java::awt::event::KeyEvent').jsget_VK_F13, JR.c('java::awt::event::KeyEvent').jsget_VK_F14, JR.c('java::awt::event::KeyEvent').jsget_VK_F15, JR.c('java::awt::event::KeyEvent').jsget_VK_F16, JR.c('java::awt::event::KeyEvent').jsget_VK_F17, JR.c('java::awt::event::KeyEvent').jsget_VK_F18, JR.c('java::awt::event::KeyEvent').jsget_VK_F19, JR.c('java::awt::event::KeyEvent').jsget_VK_F20, JR.c('java::awt::event::KeyEvent').jsget_VK_F21, JR.c('java::awt::event::KeyEvent').jsget_VK_F22, JR.c('java::awt::event::KeyEvent').jsget_VK_F23, JR.c('java::awt::event::KeyEvent').jsget_VK_F24, JR.c('java::awt::event::KeyEvent').jsget_VK_ACCEPT, JR.c('java::awt::event::KeyEvent').jsget_VK_ADD, JR.c('java::awt::event::KeyEvent').jsget_VK_AGAIN, JR.c('java::awt::event::KeyEvent').jsget_VK_ALL_CANDIDATES, JR.c('java::awt::event::KeyEvent').jsget_VK_ALPHANUMERIC, JR.c('java::awt::event::KeyEvent').jsget_VK_ALT, JR.c('java::awt::event::KeyEvent').jsget_VK_ALT_GRAPH, JR.c('java::awt::event::KeyEvent').jsget_VK_AMPERSAND, JR.c('java::awt::event::KeyEvent').jsget_VK_ASTERISK, JR.c('java::awt::event::KeyEvent').jsget_VK_AT, JR.c('java::awt::event::KeyEvent').jsget_VK_BACK_QUOTE, JR.c('java::awt::event::KeyEvent').jsget_VK_BACK_SLASH, JR.c('java::awt::event::KeyEvent').jsget_VK_BACK_SPACE, JR.c('java::awt::event::KeyEvent').jsget_VK_BEGIN, JR.c('java::awt::event::KeyEvent').jsget_VK_BRACELEFT, JR.c('java::awt::event::KeyEvent').jsget_VK_BRACERIGHT, JR.c('java::awt::event::KeyEvent').jsget_VK_CANCEL, JR.c('java::awt::event::KeyEvent').jsget_VK_CAPS_LOCK, JR.c('java::awt::event::KeyEvent').jsget_VK_CIRCUMFLEX, JR.c('java::awt::event::KeyEvent').jsget_VK_CLEAR, JR.c('java::awt::event::KeyEvent').jsget_VK_CLOSE_BRACKET, JR.c('java::awt::event::KeyEvent').jsget_VK_CODE_INPUT, JR.c('java::awt::event::KeyEvent').jsget_VK_COLON, JR.c('java::awt::event::KeyEvent').jsget_VK_COMMA, JR.c('java::awt::event::KeyEvent').jsget_VK_COMPOSE, JR.c('java::awt::event::KeyEvent').jsget_VK_CONTEXT_MENU, JR.c('java::awt::event::KeyEvent').jsget_VK_CONTROL, JR.c('java::awt::event::KeyEvent').jsget_VK_CONVERT, JR.c('java::awt::event::KeyEvent').jsget_VK_COPY, JR.c('java::awt::event::KeyEvent').jsget_VK_CUT, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_ABOVEDOT, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_ABOVERING, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_ACUTE, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_BREVE, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_CARON, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_CEDILLA, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_CIRCUMFLEX, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_DIAERESIS, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_DOUBLEACUTE, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_GRAVE, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_IOTA, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_MACRON, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_OGONEK, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_SEMIVOICED_SOUND, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_TILDE, JR.c('java::awt::event::KeyEvent').jsget_VK_DEAD_VOICED_SOUND, JR.c('java::awt::event::KeyEvent').jsget_VK_DECIMAL, JR.c('java::awt::event::KeyEvent').jsget_VK_DELETE, JR.c('java::awt::event::KeyEvent').jsget_VK_DIVIDE, JR.c('java::awt::event::KeyEvent').jsget_VK_DOLLAR, JR.c('java::awt::event::KeyEvent').jsget_VK_DOWN, JR.c('java::awt::event::KeyEvent').jsget_VK_END, JR.c('java::awt::event::KeyEvent').jsget_VK_ENTER, JR.c('java::awt::event::KeyEvent').jsget_VK_EQUALS, JR.c('java::awt::event::KeyEvent').jsget_VK_ESCAPE, JR.c('java::awt::event::KeyEvent').jsget_VK_EURO_SIGN, JR.c('java::awt::event::KeyEvent').jsget_VK_EXCLAMATION_MARK, JR.c('java::awt::event::KeyEvent').jsget_VK_FINAL, JR.c('java::awt::event::KeyEvent').jsget_VK_FIND, JR.c('java::awt::event::KeyEvent').jsget_VK_FULL_WIDTH, JR.c('java::awt::event::KeyEvent').jsget_VK_GREATER, JR.c('java::awt::event::KeyEvent').jsget_VK_HALF_WIDTH, JR.c('java::awt::event::KeyEvent').jsget_VK_HELP, JR.c('java::awt::event::KeyEvent').jsget_VK_HIRAGANA, JR.c('java::awt::event::KeyEvent').jsget_VK_HOME, JR.c('java::awt::event::KeyEvent').jsget_VK_INPUT_METHOD_ON_OFF, JR.c('java::awt::event::KeyEvent').jsget_VK_INSERT, JR.c('java::awt::event::KeyEvent').jsget_VK_INVERTED_EXCLAMATION_MARK, JR.c('java::awt::event::KeyEvent').jsget_VK_JAPANESE_HIRAGANA, JR.c('java::awt::event::KeyEvent').jsget_VK_JAPANESE_KATAKANA, JR.c('java::awt::event::KeyEvent').jsget_VK_JAPANESE_ROMAN, JR.c('java::awt::event::KeyEvent').jsget_VK_KANA, JR.c('java::awt::event::KeyEvent').jsget_VK_KANA_LOCK, JR.c('java::awt::event::KeyEvent').jsget_VK_KANJI, JR.c('java::awt::event::KeyEvent').jsget_VK_KATAKANA, JR.c('java::awt::event::KeyEvent').jsget_VK_KP_DOWN, JR.c('java::awt::event::KeyEvent').jsget_VK_KP_LEFT, JR.c('java::awt::event::KeyEvent').jsget_VK_KP_RIGHT, JR.c('java::awt::event::KeyEvent').jsget_VK_KP_UP, JR.c('java::awt::event::KeyEvent').jsget_VK_LEFT, JR.c('java::awt::event::KeyEvent').jsget_VK_LEFT_PARENTHESIS, JR.c('java::awt::event::KeyEvent').jsget_VK_LESS, JR.c('java::awt::event::KeyEvent').jsget_VK_META, JR.c('java::awt::event::KeyEvent').jsget_VK_MINUS, JR.c('java::awt::event::KeyEvent').jsget_VK_MODECHANGE, JR.c('java::awt::event::KeyEvent').jsget_VK_MULTIPLY, JR.c('java::awt::event::KeyEvent').jsget_VK_NONCONVERT, JR.c('java::awt::event::KeyEvent').jsget_VK_NUMBER_SIGN, JR.c('java::awt::event::KeyEvent').jsget_VK_OPEN_BRACKET, JR.c('java::awt::event::KeyEvent').jsget_VK_PAGE_DOWN, JR.c('java::awt::event::KeyEvent').jsget_VK_PAGE_UP, JR.c('java::awt::event::KeyEvent').jsget_VK_PASTE, JR.c('java::awt::event::KeyEvent').jsget_VK_PAUSE, JR.c('java::awt::event::KeyEvent').jsget_VK_PERIOD, JR.c('java::awt::event::KeyEvent').jsget_VK_PLUS, JR.c('java::awt::event::KeyEvent').jsget_VK_PREVIOUS_CANDIDATE, JR.c('java::awt::event::KeyEvent').jsget_VK_PRINTSCREEN, JR.c('java::awt::event::KeyEvent').jsget_VK_PROPS, JR.c('java::awt::event::KeyEvent').jsget_VK_QUOTE, JR.c('java::awt::event::KeyEvent').jsget_VK_QUOTEDBL, JR.c('java::awt::event::KeyEvent').jsget_VK_RIGHT, JR.c('java::awt::event::KeyEvent').jsget_VK_RIGHT_PARENTHESIS, JR.c('java::awt::event::KeyEvent').jsget_VK_SCROLL_LOCK, JR.c('java::awt::event::KeyEvent').jsget_VK_SEMICOLON, JR.c('java::awt::event::KeyEvent').jsget_VK_SEPARATER, JR.c('java::awt::event::KeyEvent').jsget_VK_SEPARATOR, JR.c('java::awt::event::KeyEvent').jsget_VK_SHIFT, JR.c('java::awt::event::KeyEvent').jsget_VK_SLASH, JR.c('java::awt::event::KeyEvent').jsget_VK_SPACE, JR.c('java::awt::event::KeyEvent').jsget_VK_STOP, JR.c('java::awt::event::KeyEvent').jsget_VK_SUBTRACT, JR.c('java::awt::event::KeyEvent').jsget_VK_TAB, JR.c('java::awt::event::KeyEvent').jsget_VK_UNDEFINED, JR.c('java::awt::event::KeyEvent').jsget_VK_UNDERSCORE, JR.c('java::awt::event::KeyEvent').jsget_VK_UNDO, JR.c('java::awt::event::KeyEvent').jsget_VK_UP, JR.c('java::awt::event::KeyEvent').jsget_VK_WINDOWS,];
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        {
            {
                my $index = 0;
                loop (; ($index < $jsf_KeySingletonFactory__keyArray.elems); JR.inc('INT', $index, 1)) {
                my $keyAsString = JR.c('java::awt::event::KeyEvent').getKeyText_1($jsf_KeySingletonFactory__keyArray[$index]);
                $jsf_KeySingletonFactory__keyStringHashtable.put_2($keyAsString, $jsf_KeySingletonFactory__keyArray[$index]);
            }
            }
            CATCH { default {
                my $jcaughtN75846 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75846, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75846;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, 'KeySingleFactory', $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN75846);
                }
            } }
        }
    }
    method jsget_keyStringHashtable() is rw { $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit; $jsf_KeySingletonFactory__keyStringHashtable }
    method jsget_keyArray() is rw { $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit; $jsf_KeySingletonFactory__keyArray }

    method initFields_KeySingletonFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_KeySingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_KeySingletonFactory();
        self;
    }
    method getHashtable_0() {
        $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit;
        return $jsf_KeySingletonFactory__keyStringHashtable;
    }
    method getInstance_1($index is copy) {
        $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit;
        return JR.c('java::lang::Integer').valueOf_1($index);
    }
    method getArray_0() {
        $jci_KeySingletonFactory or org::allbinary::input::KeySingletonFactory.jclinit;
        return $jsf_KeySingletonFactory__keyArray;
    }
}


JR.register('org::allbinary::input::KeySingletonFactory', org::allbinary::input::KeySingletonFactory);

