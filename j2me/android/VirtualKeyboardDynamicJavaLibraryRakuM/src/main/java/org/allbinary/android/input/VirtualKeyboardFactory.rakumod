# Generated Code Do Not Modify
# package org.allbinary.android.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_VirtualKeyboardFactory;
my $jsf_VirtualKeyboardFactory__virtualKeyboard = Any;

class org::allbinary::android::input::VirtualKeyboardFactory is java::lang::Object {

    submethod TWEAK() { $jci_VirtualKeyboardFactory or org::allbinary::android::input::VirtualKeyboardFactory.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboardFactory;
        $jci_VirtualKeyboardFactory = True;
        $jsf_VirtualKeyboardFactory__virtualKeyboard = JR.c('org::allbinary::android::input::VirtualKeyboard').jsget_NULL_VIRTUAL_KEYBOARD;
    }
    method jsget_virtualKeyboard() is rw { $jci_VirtualKeyboardFactory or org::allbinary::android::input::VirtualKeyboardFactory.jclinit; $jsf_VirtualKeyboardFactory__virtualKeyboard }

    method initFields_VirtualKeyboardFactory() {
        self;
    }

    method jinit_VirtualKeyboardFactory_0() {
        self.jinit_Object_0();
        self.initFields_VirtualKeyboardFactory();
        self;
    }
    method init_1($activity is copy) {
        $jci_VirtualKeyboardFactory or org::allbinary::android::input::VirtualKeyboardFactory.jclinit;
        my $SDK_VERSION = JR.c('org::allbinary::android::AndroidInfoFactory').getInstance_0().getVersion_0();
        if (($SDK_VERSION <= 2)) {
            $jsf_VirtualKeyboardFactory__virtualKeyboard = JR.c('org::allbinary::android::input::api1::VirtualKeyboardAPI1').new.jinit_VirtualKeyboardAPI1_1($activity);
        } else {
            $jsf_VirtualKeyboardFactory__virtualKeyboard = JR.c('org::allbinary::android::input::api3::VirtualKeyboardAPI3').new.jinit_VirtualKeyboardAPI3_1($activity);
        }
    }
    method getInstance_0() {
        $jci_VirtualKeyboardFactory or org::allbinary::android::input::VirtualKeyboardFactory.jclinit;
        return $jsf_VirtualKeyboardFactory__virtualKeyboard;
    }
}


JR.register('org::allbinary::android::input::VirtualKeyboardFactory', org::allbinary::android::input::VirtualKeyboardFactory);

