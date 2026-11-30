# Generated Code Do Not Modify
# package org.allbinary.logic.java
use v6.d;
need JR;
need java::lang::Object;
my $jci_JNDIUtil;

class org::allbinary::logic::java::JNDIUtil is java::lang::Object {

    submethod TWEAK() { $jci_JNDIUtil or org::allbinary::logic::java::JNDIUtil.jclinit; }

    method jclinit() {
        return if $jci_JNDIUtil;
        $jci_JNDIUtil = True;
    }

    method initFields_JNDIUtil() {
        self;
    }

    method jinit_JNDIUtil_0() {
        self.jinit_Object_0();
        self.initFields_JNDIUtil();
        self;
    }
}


JR.register('org::allbinary::logic::java::JNDIUtil', org::allbinary::logic::java::JNDIUtil);

