# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidInfoFactory;
my $jsf_AndroidInfoFactory__instance = Any;

class org::allbinary::android::AndroidInfoFactory is java::lang::Object {
    has $.jf_version is rw = 0;

    submethod TWEAK() { $jci_AndroidInfoFactory or org::allbinary::android::AndroidInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_AndroidInfoFactory;
        $jci_AndroidInfoFactory = True;
        $jsf_AndroidInfoFactory__instance = JR.c('org::allbinary::android::AndroidInfoFactory').new.jinit_AndroidInfoFactory_0();
    }
    method jsget_instance() is rw { $jci_AndroidInfoFactory or org::allbinary::android::AndroidInfoFactory.jclinit; $jsf_AndroidInfoFactory__instance }

    method initFields_AndroidInfoFactory() {
        $!jf_version = JR.c('java::lang::Integer').parseInt_1(JR.c('android::os::Build').jsget_VERSION.jf_SDK);
        self;
    }

    method jinit_AndroidInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_AndroidInfoFactory();
        self;
    }
    method getInstance_0() {
        $jci_AndroidInfoFactory or org::allbinary::android::AndroidInfoFactory.jclinit;
        return $jsf_AndroidInfoFactory__instance;
    }
    method getVersion_0() {
        return $!jf_version;
    }
}


JR.register('org::allbinary::android::AndroidInfoFactory', org::allbinary::android::AndroidInfoFactory);

