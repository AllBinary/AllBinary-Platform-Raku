# Generated Code Do Not Modify
# package org.allbinary.android.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_VirtualKeyboard;
my $jsf_VirtualKeyboard__NULL_VIRTUAL_KEYBOARD = Any;

class org::allbinary::android::input::VirtualKeyboard is java::lang::Object {

    submethod TWEAK() { $jci_VirtualKeyboard or org::allbinary::android::input::VirtualKeyboard.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboard;
        $jci_VirtualKeyboard = True;
        $jsf_VirtualKeyboard__NULL_VIRTUAL_KEYBOARD = JR.c('org::allbinary::android::input::VirtualKeyboard').new.jinit_VirtualKeyboard_0();
    }
    method jsget_NULL_VIRTUAL_KEYBOARD() is rw { $jci_VirtualKeyboard or org::allbinary::android::input::VirtualKeyboard.jclinit; $jsf_VirtualKeyboard__NULL_VIRTUAL_KEYBOARD }

    method initFields_VirtualKeyboard() {
        self;
    }

    method jinit_VirtualKeyboard_0() {
        self.jinit_Object_0();
        self.initFields_VirtualKeyboard();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onVirtualKeyboardEvent_1($virtualKeyboardEvent is copy) {
    }
    method forceHide_0() {
    }
    method hide_0() {
    }
}


JR.register('org::allbinary::android::input::VirtualKeyboard', org::allbinary::android::input::VirtualKeyboard);

