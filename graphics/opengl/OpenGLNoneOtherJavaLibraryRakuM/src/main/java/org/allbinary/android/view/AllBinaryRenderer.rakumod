# Generated Code Do Not Modify
# package org.allbinary.android.view
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryRenderer;
my $jsf_AllBinaryRenderer__instance = Any;

class org::allbinary::android::view::AllBinaryRenderer is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryRenderer or org::allbinary::android::view::AllBinaryRenderer.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryRenderer;
        $jci_AllBinaryRenderer = True;
        $jsf_AllBinaryRenderer__instance = JR.c('org::allbinary::android::view::AllBinaryRenderer').new.jinit_AllBinaryRenderer_0();
    }
    method jsget_instance() is rw { $jci_AllBinaryRenderer or org::allbinary::android::view::AllBinaryRenderer.jclinit; $jsf_AllBinaryRenderer__instance }

    method initFields_AllBinaryRenderer() {
        self;
    }

    method jinit_AllBinaryRenderer_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryRenderer();
        self;
    }
    method getInstance_0() {
        $jci_AllBinaryRenderer or org::allbinary::android::view::AllBinaryRenderer.jclinit;
        return $jsf_AllBinaryRenderer__instance;
    }
    method setRunnable_1($runnable is copy) {
    }
    method clearRunnable_0() {
    }
}


JR.register('org::allbinary::android::view::AllBinaryRenderer', org::allbinary::android::view::AllBinaryRenderer);

