# Generated Code Do Not Modify
# package org.allbinary.android.view
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseViewWrapper;
my $jsf_BaseViewWrapper__NULL_VIEW_WRAPPER = Any;

class org::allbinary::android::view::BaseViewWrapper is java::lang::Object {

    submethod TWEAK() { $jci_BaseViewWrapper or org::allbinary::android::view::BaseViewWrapper.jclinit; }

    method jclinit() {
        return if $jci_BaseViewWrapper;
        $jci_BaseViewWrapper = True;
        $jsf_BaseViewWrapper__NULL_VIEW_WRAPPER = JR.c('org::allbinary::android::view::BaseViewWrapper').new.jinit_BaseViewWrapper_0();
    }
    method jsget_NULL_VIEW_WRAPPER() is rw { $jci_BaseViewWrapper or org::allbinary::android::view::BaseViewWrapper.jclinit; $jsf_BaseViewWrapper__NULL_VIEW_WRAPPER }

    method initFields_BaseViewWrapper() {
        self;
    }

    method jinit_BaseViewWrapper_0() {
        self.jinit_Object_0();
        self.initFields_BaseViewWrapper();
        self;
    }
    method invalidate_0() {
    }
    method postInvalidate_0() {
    }
}


JR.register('org::allbinary::android::view::BaseViewWrapper', org::allbinary::android::view::BaseViewWrapper);

