# Generated Code Do Not Modify
# package org.allbinary
use v6.d;
need JR;
need java::lang::Object;
my $jci_KotlinUtil;

class org::allbinary::KotlinUtil is java::lang::Object {

    submethod TWEAK() { $jci_KotlinUtil or org::allbinary::KotlinUtil.jclinit; }

    method jclinit() {
        return if $jci_KotlinUtil;
        $jci_KotlinUtil = True;
    }

    method initFields_KotlinUtil() {
        self;
    }

    method jinit_KotlinUtil_0() {
        self.jinit_Object_0();
        self.initFields_KotlinUtil();
        self;
    }
    method isKotlin_0() {
        $jci_KotlinUtil or org::allbinary::KotlinUtil.jclinit;
        return False;
    }
    method getShortName_0() {
        $jci_KotlinUtil or org::allbinary::KotlinUtil.jclinit;
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::KotlinUtil', org::allbinary::KotlinUtil);

