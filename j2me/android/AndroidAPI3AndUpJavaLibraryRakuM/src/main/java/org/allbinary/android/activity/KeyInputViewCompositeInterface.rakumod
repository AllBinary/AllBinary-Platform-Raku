# Generated Code Do Not Modify
# package org.allbinary.android.activity
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::activity::ViewCompositeInterface;
my $jci_KeyInputViewCompositeInterface;

role org::allbinary::android::activity::KeyInputViewCompositeInterface does org::allbinary::android::activity::ViewCompositeInterface {
}

class org::allbinary::android::activity::KeyInputViewCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_KeyInputViewCompositeInterface;
        $jci_KeyInputViewCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::android::activity::KeyInputViewCompositeInterface', org::allbinary::android::activity::KeyInputViewCompositeInterface);
JR.register('org::allbinary::android::activity::KeyInputViewCompositeInterface_jstatics', org::allbinary::android::activity::KeyInputViewCompositeInterface_jstatics);
#jdeclare: setKeyInputView_1

