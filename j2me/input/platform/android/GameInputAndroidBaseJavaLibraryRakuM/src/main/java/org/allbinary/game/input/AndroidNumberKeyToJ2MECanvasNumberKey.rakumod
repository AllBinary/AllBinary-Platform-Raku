# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidNumberKeyToJ2MECanvasNumberKey;
my $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap = Any;

class org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey is java::lang::Object {

    submethod TWEAK() { $jci_AndroidNumberKeyToJ2MECanvasNumberKey or org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey.jclinit; }

    method jclinit() {
        return if $jci_AndroidNumberKeyToJ2MECanvasNumberKey;
        $jci_AndroidNumberKeyToJ2MECanvasNumberKey = True;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap = JR.newArray(17, 0);
    }
    method jsget_androidtoJavaMicroEditionKeyMap() is rw { $jci_AndroidNumberKeyToJ2MECanvasNumberKey or org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey.jclinit; $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap }

    method initFields_AndroidNumberKeyToJ2MECanvasNumberKey() {
        self;
    }
    method init_0() {
        $jci_AndroidNumberKeyToJ2MECanvasNumberKey or org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey.jclinit;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_0] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_1] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM1;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_2] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM2;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_3] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM3;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_4] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM4;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_5] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM5;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_6] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM6;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_7] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM7;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_8] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM8;
        $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[JR.c('android::view::KeyEvent').jsget_KEYCODE_9] = JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM9;
    }
    method jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0() {
        self.jinit_Object_0();
        self.initFields_AndroidNumberKeyToJ2MECanvasNumberKey();
        self;
    }
    method getKey_1($key is copy) {
        $jci_AndroidNumberKeyToJ2MECanvasNumberKey or org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey.jclinit;
        if (($key < $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap.elems)) {
            my $value = $jsf_AndroidNumberKeyToJ2MECanvasNumberKey__androidtoJavaMicroEditionKeyMap[$key];
            if (($value != 0)) {
                return $value;
            }
        }
        return $key;
    }
}


JR.register('org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey', org::allbinary::game::input::AndroidNumberKeyToJ2MECanvasNumberKey);

