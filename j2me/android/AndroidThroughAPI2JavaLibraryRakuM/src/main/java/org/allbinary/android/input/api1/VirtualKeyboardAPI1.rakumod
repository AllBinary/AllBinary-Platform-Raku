# Generated Code Do Not Modify
# package org.allbinary.android.input.api1
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::VirtualKeyboard;
need org::allbinary::input::event::VirtualKeyboardEventListenerInterface;
my $jci_VirtualKeyboardAPI1;
my $jsf_VirtualKeyboardAPI1__MIN_API = 1;
my $jsf_VirtualKeyboardAPI1__MAX_API = 2;

class org::allbinary::android::input::api1::VirtualKeyboardAPI1 is org::allbinary::android::input::VirtualKeyboard does org::allbinary::input::event::VirtualKeyboardEventListenerInterface {

    submethod TWEAK() { $jci_VirtualKeyboardAPI1 or org::allbinary::android::input::api1::VirtualKeyboardAPI1.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboardAPI1;
        $jci_VirtualKeyboardAPI1 = True;
        org::allbinary::android::input::VirtualKeyboard.jclinit;
    }
    method jsget_MIN_API() is rw { $jci_VirtualKeyboardAPI1 or org::allbinary::android::input::api1::VirtualKeyboardAPI1.jclinit; $jsf_VirtualKeyboardAPI1__MIN_API }
    method jsget_MAX_API() is rw { $jci_VirtualKeyboardAPI1 or org::allbinary::android::input::api1::VirtualKeyboardAPI1.jclinit; $jsf_VirtualKeyboardAPI1__MAX_API }

    method initFields_VirtualKeyboardAPI1() {
        self;
    }
    method jinit_VirtualKeyboardAPI1_1($activity is copy) {
        self.jinit_VirtualKeyboard_0();
        self.initFields_VirtualKeyboardAPI1();
        self;
    }
    method onVirtualKeyboardEvent_1($virtualKeyboardEvent is copy) {
        self.org::allbinary::android::input::VirtualKeyboard::onVirtualKeyboardEvent_1($virtualKeyboardEvent);
    }
    method onEvent_1($eventObject is copy) {
        self.org::allbinary::android::input::VirtualKeyboard::onEvent_1($eventObject);
    }
}


JR.register('org::allbinary::android::input::api1::VirtualKeyboardAPI1', org::allbinary::android::input::api1::VirtualKeyboardAPI1);

