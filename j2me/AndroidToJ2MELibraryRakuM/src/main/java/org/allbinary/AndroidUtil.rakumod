# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_AndroidUtil;
my $jsf_AndroidUtil__NULL_ACTIVITY = Any;
my $jsf_AndroidUtil__version = 0;

class org::allbinary::AndroidUtil is java::lang::Object {

    submethod TWEAK() { $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit; }

    method jclinit() {
        return if $jci_AndroidUtil;
        $jci_AndroidUtil = True;
        $jsf_AndroidUtil__NULL_ACTIVITY = JR.c('android::app::Activity').new.jinit_Activity_0();
        $jsf_AndroidUtil__version = JR.c('java::lang::Integer').parseInt_1(JR.c('android::os::Build').jsget_VERSION.jf_SDK);
    }
    method jsget_NULL_ACTIVITY() is rw { $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit; $jsf_AndroidUtil__NULL_ACTIVITY }
    method jsget_version() is rw { $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit; $jsf_AndroidUtil__version }

    method initFields_AndroidUtil() {
        self;
    }

    method jinit_AndroidUtil_0() {
        self.jinit_Object_0();
        self.initFields_AndroidUtil();
        self;
    }
    method isMemoryRestrictive_0() {
        $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit;
        if (($jsf_AndroidUtil__version < 30)) {
            return True;
        }
        return False;
    }
    method isAndroid_0() {
        $jci_AndroidUtil or org::allbinary::AndroidUtil.jclinit;
        return True;
    }
}


JR.register('org::allbinary::AndroidUtil', org::allbinary::AndroidUtil);

