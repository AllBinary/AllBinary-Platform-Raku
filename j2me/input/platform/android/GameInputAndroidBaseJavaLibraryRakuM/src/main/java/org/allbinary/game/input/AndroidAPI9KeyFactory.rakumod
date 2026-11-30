# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::AndroidKeyFactory;
my $jci_AndroidAPI9KeyFactory;
my $jsf_AndroidAPI9KeyFactory__instance = Any;

class org::allbinary::game::input::AndroidAPI9KeyFactory is org::allbinary::game::input::AndroidKeyFactory {

    submethod TWEAK() { $jci_AndroidAPI9KeyFactory or org::allbinary::game::input::AndroidAPI9KeyFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidAPI9KeyFactory;
        $jci_AndroidAPI9KeyFactory = True;
        org::allbinary::game::input::AndroidKeyFactory.jclinit;
        $jsf_AndroidAPI9KeyFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_AndroidAPI9KeyFactory or org::allbinary::game::input::AndroidAPI9KeyFactory.jclinit; $jsf_AndroidAPI9KeyFactory__instance }

    method initFields_AndroidAPI9KeyFactory() {
        self;
    }
    method getInstance_0() {
        $jci_AndroidAPI9KeyFactory or org::allbinary::game::input::AndroidAPI9KeyFactory.jclinit;
        if ((JR.same($jsf_AndroidAPI9KeyFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_AndroidAPI9KeyFactory__instance = JR.c('org::allbinary::game::input::AndroidAPI9KeyFactory').new.jinit_AndroidAPI9KeyFactory_0();
        }
        return $jsf_AndroidAPI9KeyFactory__instance;
    }
    method jinit_AndroidAPI9KeyFactory_0() {
        self.jinit_AndroidKeyFactory_0();
        self.initFields_AndroidAPI9KeyFactory();
        self.jf_KEYCODE_BUTTON_L1 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_L1, 'BUTTON L1');
        self.jf_KEYCODE_BUTTON_R1 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_R1, 'BUTTON R1');
        self.jf_KEYCODE_BUTTON_THUMBR = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_THUMBR, 'BUTTON THUMBR');
        self.jf_KEYCODE_BUTTON_THUMBL = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_THUMBL, 'BUTTON THUMBL');
        self.jf_KEYCODE_BUTTON_START = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_START, 'BUTTON START');
        self.jf_KEYCODE_BUTTON_MODE = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_MODE, 'BUTTON MODE');
        self.jf_KEYCODE_BUTTON_B = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_B, 'BUTTON B');
        self.jf_KEYCODE_BUTTON_A = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_A, 'BUTTON A');
        self.jf_KEYCODE_BUTTON_X = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_X, 'BUTTON X');
        self.jf_KEYCODE_BUTTON_Y = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_Y, 'BUTTON Y');
        self.jf_KEYCODE_BUTTON_L2 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_L2, 'BUTTON L2');
        self.jf_KEYCODE_BUTTON_R2 = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_R2, 'BUTTON R2');
        self.jf_KEYCODE_BUTTON_SELECT = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_SELECT, 'BUTTON SELECT');
        self.jf_KEYCODE_BUTTON_C = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_C, 'BUTTON C');
        self.jf_KEYCODE_BUTTON_Z = JR.c('org::allbinary::game::input::AndroidGameKey').new.jinit_AndroidGameKey_2(JR.c('android::view::KeyEvent').jsget_KEYCODE_BUTTON_Z, 'BUTTON Z');
        self;
    }
}


JR.register('org::allbinary::game::input::AndroidAPI9KeyFactory', org::allbinary::game::input::AndroidAPI9KeyFactory);

