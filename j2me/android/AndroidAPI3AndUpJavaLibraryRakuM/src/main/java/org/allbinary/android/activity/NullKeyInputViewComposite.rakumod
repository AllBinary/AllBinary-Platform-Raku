# Generated Code Do Not Modify
# package org.allbinary.android.activity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::activity::KeyInputViewCompositeInterface;
my $jci_NullKeyInputViewComposite;
my $jsf_NullKeyInputViewComposite__NULL_KEY_INPUT_VIEW_COMPOSITE = Any;

class org::allbinary::android::activity::NullKeyInputViewComposite is java::lang::Object does org::allbinary::android::activity::KeyInputViewCompositeInterface {

    submethod TWEAK() { $jci_NullKeyInputViewComposite or org::allbinary::android::activity::NullKeyInputViewComposite.jclinit; }

    method jclinit() {
        return if $jci_NullKeyInputViewComposite;
        $jci_NullKeyInputViewComposite = True;
        $jsf_NullKeyInputViewComposite__NULL_KEY_INPUT_VIEW_COMPOSITE = JR.c('org::allbinary::android::activity::NullKeyInputViewComposite').new.jinit_NullKeyInputViewComposite_0();
    }
    method jsget_NULL_KEY_INPUT_VIEW_COMPOSITE() is rw { $jci_NullKeyInputViewComposite or org::allbinary::android::activity::NullKeyInputViewComposite.jclinit; $jsf_NullKeyInputViewComposite__NULL_KEY_INPUT_VIEW_COMPOSITE }

    method initFields_NullKeyInputViewComposite() {
        self;
    }

    method jinit_NullKeyInputViewComposite_0() {
        self.jinit_Object_0();
        self.initFields_NullKeyInputViewComposite();
        self;
    }
    method setKeyInputView_1($keyInputView is copy) {
    }
    method getRootView_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getView_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method runOnUiThread_1($action is copy) {
    }
}


JR.register('org::allbinary::android::activity::NullKeyInputViewComposite', org::allbinary::android::activity::NullKeyInputViewComposite);

