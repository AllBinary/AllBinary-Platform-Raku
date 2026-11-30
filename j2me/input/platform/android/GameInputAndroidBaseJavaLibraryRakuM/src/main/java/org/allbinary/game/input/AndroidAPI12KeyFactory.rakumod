# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::AndroidAPI9KeyFactory;
my $jci_AndroidAPI12KeyFactory;
my $jsf_AndroidAPI12KeyFactory__instance12 = Any;

class org::allbinary::game::input::AndroidAPI12KeyFactory is org::allbinary::game::input::AndroidAPI9KeyFactory {

    submethod TWEAK() { $jci_AndroidAPI12KeyFactory or org::allbinary::game::input::AndroidAPI12KeyFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidAPI12KeyFactory;
        $jci_AndroidAPI12KeyFactory = True;
        org::allbinary::game::input::AndroidAPI9KeyFactory.jclinit;
        $jsf_AndroidAPI12KeyFactory__instance12 = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance12() is rw { $jci_AndroidAPI12KeyFactory or org::allbinary::game::input::AndroidAPI12KeyFactory.jclinit; $jsf_AndroidAPI12KeyFactory__instance12 }

    method initFields_AndroidAPI12KeyFactory() {
        self;
    }
    method getAPI12Instance_0() {
        $jci_AndroidAPI12KeyFactory or org::allbinary::game::input::AndroidAPI12KeyFactory.jclinit;
        if ((JR.same($jsf_AndroidAPI12KeyFactory__instance12, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AndroidAPI12KeyFactory__instance12 = JR.c('org::allbinary::game::input::AndroidAPI12KeyFactory').new.jinit_AndroidAPI12KeyFactory_0();
        }
        return $jsf_AndroidAPI12KeyFactory__instance12;
    }
    method jinit_AndroidAPI12KeyFactory_0() {
        self.jinit_AndroidAPI9KeyFactory_0();
        self.initFields_AndroidAPI12KeyFactory();
        self.jf_KEYCODE_BUTTON_1 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_1, 'BUTTON 1');
        self.jf_KEYCODE_BUTTON_10 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_10, 'BUTTON 10');
        self.jf_KEYCODE_BUTTON_11 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_11, 'BUTTON 11');
        self.jf_KEYCODE_BUTTON_12 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_12, 'BUTTON 12');
        self.jf_KEYCODE_BUTTON_13 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_13, 'BUTTON 13');
        self.jf_KEYCODE_BUTTON_14 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_14, 'BUTTON 14');
        self.jf_KEYCODE_BUTTON_15 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_15, 'BUTTON 15');
        self.jf_KEYCODE_BUTTON_16 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_16, 'BUTTON 16');
        self.jf_KEYCODE_BUTTON_2 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_2, 'BUTTON 2');
        self.jf_KEYCODE_BUTTON_3 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_3, 'BUTTON 3');
        self.jf_KEYCODE_BUTTON_4 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_4, 'BUTTON 4');
        self.jf_KEYCODE_BUTTON_5 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_5, 'BUTTON 5');
        self.jf_KEYCODE_BUTTON_6 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_6, 'BUTTON 6');
        self.jf_KEYCODE_BUTTON_7 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_7, 'BUTTON 7');
        self.jf_KEYCODE_BUTTON_8 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_8, 'BUTTON 8');
        self.jf_KEYCODE_BUTTON_9 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_9, 'BUTTON 9');
        self;
    }
}


JR.register('org::allbinary::game::input::AndroidAPI12KeyFactory', org::allbinary::game::input::AndroidAPI12KeyFactory);

