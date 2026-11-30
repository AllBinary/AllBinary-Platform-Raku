# Generated Code Do Not Modify
# package org.allbinary.android.activity
use v6.d;
need JR;
need java::lang::Object;
need android::app::Activity;
need org::allbinary::game::configuration::event::GameFeatureListenerInterface;
need org::allbinary::game::configuration::event::GameInitializedListenerInterface;
need org::allbinary::android::activity::SimpleProgressActivityInterface;
need org::allbinary::android::activity::KeyInputViewCompositeInterface;
need org::allbinary::android::GenericMotionEventVerifyInterface;
my $jci_MidletActivityBase;

class org::allbinary::android::activity::MidletActivityBase is android::app::Activity does org::allbinary::game::configuration::event::GameFeatureListenerInterface does org::allbinary::game::configuration::event::GameInitializedListenerInterface does org::allbinary::android::activity::SimpleProgressActivityInterface does org::allbinary::android::activity::KeyInputViewCompositeInterface does org::allbinary::android::GenericMotionEventVerifyInterface {

    submethod TWEAK() { $jci_MidletActivityBase or org::allbinary::android::activity::MidletActivityBase.jclinit; }

    method jclinit() {
        return if $jci_MidletActivityBase;
        $jci_MidletActivityBase = True;
        android::app::Activity.jclinit;
    }

    method initFields_MidletActivityBase() {
        self;
    }

    method jinit_MidletActivityBase_0() {
        self.jinit_Activity_0();
        self.initFields_MidletActivityBase();
        self;
    }
    method onGameFeatureChange_1($gameFeatureEvent is copy) {
    }
    method onEvent_1($eventObject is copy) {
    }
    method onGameInitialized_1($gameInitializedEvent is copy) {
    }
    method onSetProgress_2($value is copy, $text is copy) {
    }
    method onDismissProgress_1($animationSequence is copy) {
    }
    method onShowProgress_2($indeterminate is copy, $animationSequence is copy) {
    }
    method getRootView_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getView_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setKeyInputView_1($keyInputView is copy) {
    }
    method onGenericMotionEvent_1($event is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::android::activity::MidletActivityBase', org::allbinary::android::activity::MidletActivityBase);

