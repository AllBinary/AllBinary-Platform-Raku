# Generated Code Do Not Modify
# package org.allbinary.android.view
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::android::view::BaseViewWrapper;
my $jci_ViewWrapper;

class org::allbinary::android::view::ViewWrapper is org::allbinary::android::view::BaseViewWrapper {
    has $.jf_view is rw = Any;

    submethod TWEAK() { $jci_ViewWrapper or org::allbinary::android::view::ViewWrapper.jclinit; }

    method jclinit() {
        return if $jci_ViewWrapper;
        $jci_ViewWrapper = True;
        org::allbinary::android::view::BaseViewWrapper.jclinit;
    }

    method initFields_ViewWrapper() {
        self;
    }
    method jinit_ViewWrapper_1($view is copy) {
        self.jinit_BaseViewWrapper_0();
        self.initFields_ViewWrapper();
        $!jf_view = $view;
        self;
    }
    method invalidate_0() {
        $!jf_view.invalidate_0();
    }
    method postInvalidate_0() {
        $!jf_view.postInvalidate_0();
    }
}


JR.register('org::allbinary::android::view::ViewWrapper', org::allbinary::android::view::ViewWrapper);

