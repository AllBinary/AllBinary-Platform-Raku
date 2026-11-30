# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::input::VirtualKeyboard;
need org::allbinary::input::event::VirtualKeyboardEventListenerInterface;
my $jci_VirtualKeyboardAPI3;
my $jsf_VirtualKeyboardAPI3__MAX_API = 0;
my $jsf_VirtualKeyboardAPI3__MIN_API = 3;

class org::allbinary::android::input::api3::VirtualKeyboardAPI3 is org::allbinary::android::input::VirtualKeyboard does org::allbinary::input::event::VirtualKeyboardEventListenerInterface {
    has $.jf_virtualKeyboard is rw = False;
    has $.jf_activity is rw = Any;
    has $.jf_showVirtualKeyboardRunnable is rw = Any;
    has $.jf_hideVirtualKeyboardRunnable is rw = Any;

    submethod TWEAK() { $jci_VirtualKeyboardAPI3 or org::allbinary::android::input::api3::VirtualKeyboardAPI3.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboardAPI3;
        $jci_VirtualKeyboardAPI3 = True;
        org::allbinary::android::input::VirtualKeyboard.jclinit;
        $jsf_VirtualKeyboardAPI3__MAX_API = JR.c('java::lang::Integer').jsget_MAX_VALUE;
    }
    method jsget_MAX_API() is rw { $jci_VirtualKeyboardAPI3 or org::allbinary::android::input::api3::VirtualKeyboardAPI3.jclinit; $jsf_VirtualKeyboardAPI3__MAX_API }
    method jsget_MIN_API() is rw { $jci_VirtualKeyboardAPI3 or org::allbinary::android::input::api3::VirtualKeyboardAPI3.jclinit; $jsf_VirtualKeyboardAPI3__MIN_API }

    method initFields_VirtualKeyboardAPI3() {
        self;
    }
    method jinit_VirtualKeyboardAPI3_1($activity is copy) {
        self.jinit_VirtualKeyboard_0();
        self.initFields_VirtualKeyboardAPI3();
        $!jf_activity = $activity;
        $!jf_showVirtualKeyboardRunnable = JR.c('org::allbinary::android::input::api3::ShowVirtualKeyboardRunnable').new.jinit_ShowVirtualKeyboardRunnable_1($!jf_activity);
        $!jf_hideVirtualKeyboardRunnable = JR.c('org::allbinary::android::input::api3::HideVirtualKeyboardRunnable').new.jinit_HideVirtualKeyboardRunnable_1($!jf_activity);
        my $virtualKeyboardEventHandler = JR.c('org::allbinary::input::event::VirtualKeyboardEventHandler').getInstance_0();
        $virtualKeyboardEventHandler.removeAllListeners_0();
        $virtualKeyboardEventHandler.addListenerInterface_1(self);
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onVirtualKeyboardEvent_1($virtualKeyboardEvent is copy) {
        my $isShow = $virtualKeyboardEvent.getSource_0();
        if ($isShow.booleanValue_0()) {
            self.showVirtualKeyboard_0();
        } else {
            self.hideVirtualKeyboard_0();
        }
    }
    method forceHide_0() {
        self.hideVirtualKeyboard_0();
    }
    method hide_0() {
        if ($!jf_virtualKeyboard) {
            self.forceHide_0();
        }
    }
    method showVirtualKeyboard_0() {
        $!jf_activity.runOnUiThread_1($!jf_showVirtualKeyboardRunnable);
        $!jf_virtualKeyboard = True;
    }
    method hideVirtualKeyboard_0() {
        $!jf_activity.runOnUiThread_1($!jf_hideVirtualKeyboardRunnable);
        $!jf_virtualKeyboard = False;
    }
}


JR.register('org::allbinary::android::input::api3::VirtualKeyboardAPI3', org::allbinary::android::input::api3::VirtualKeyboardAPI3);

