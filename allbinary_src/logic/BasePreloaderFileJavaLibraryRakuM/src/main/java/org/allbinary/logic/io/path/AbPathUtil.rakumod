# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbPathUtil;
my $jsf_AbPathUtil__instance = Any;

class org::allbinary::logic::io::path::AbPathUtil is java::lang::Object {
    has $.jf_NO_ABPATH is rw = Any;

    submethod TWEAK() { $jci_AbPathUtil or org::allbinary::logic::io::path::AbPathUtil.jclinit; }

    method jclinit() {
        return if $jci_AbPathUtil;
        $jci_AbPathUtil = True;
        $jsf_AbPathUtil__instance = JR.c('org::allbinary::logic::io::path::AbPathUtil').new.jinit_AbPathUtil_0();
    }
    method jsget_instance() is rw { $jci_AbPathUtil or org::allbinary::logic::io::path::AbPathUtil.jclinit; $jsf_AbPathUtil__instance }

    method initFields_AbPathUtil() {
        $!jf_NO_ABPATH = JR.c('org::allbinary::logic::io::path::AbPath').createAbPath_0();
        self;
    }

    method jinit_AbPathUtil_0() {
        self.jinit_Object_0();
        self.initFields_AbPathUtil();
        self;
    }
    method getInstance_0() {
        $jci_AbPathUtil or org::allbinary::logic::io::path::AbPathUtil.jclinit;
        return $jsf_AbPathUtil__instance;
    }
}


JR.register('org::allbinary::logic::io::path::AbPathUtil', org::allbinary::logic::io::path::AbPathUtil);

