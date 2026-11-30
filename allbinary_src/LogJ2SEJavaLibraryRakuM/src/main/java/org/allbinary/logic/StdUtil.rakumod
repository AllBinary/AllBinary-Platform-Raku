# Generated Code Do Not Modify
# package org.allbinary.logic
use v6.d;
need JR;
need java::lang::Object;
my $jci_StdUtil;
my $jsf_StdUtil__instance = Any;

class org::allbinary::logic::StdUtil is java::lang::Object {
    has $.jf_EMPTY_VECTOR is rw = Any;
    has $.jf_NULL_TABLE is rw = Any;
    has $.jf_NULL_MAP is rw = Any;

    submethod TWEAK() { $jci_StdUtil or org::allbinary::logic::StdUtil.jclinit; }

    method jclinit() {
        return if $jci_StdUtil;
        $jci_StdUtil = True;
        $jsf_StdUtil__instance = JR.c('org::allbinary::logic::StdUtil').new.jinit_StdUtil_0();
    }
    method jsget_instance() is rw { $jci_StdUtil or org::allbinary::logic::StdUtil.jclinit; $jsf_StdUtil__instance }

    method initFields_StdUtil() {
        $!jf_EMPTY_VECTOR = self.createVector_0();
        $!jf_NULL_TABLE = self.createHashtable_0();
        $!jf_NULL_MAP = self.createHashMap_0();
        self;
    }

    method jinit_StdUtil_0() {
        self.jinit_Object_0();
        self.initFields_StdUtil();
        self;
    }
    method getInstance_0() {
        $jci_StdUtil or org::allbinary::logic::StdUtil.jclinit;
        return $jsf_StdUtil__instance;
    }
    method createStack_0() {
        return JR.c('org::allbinary::util::ABStack').new.jinit_ABStack_0();
    }
    method createVector_0() {
        return JR.c('org::allbinary::util::ABVector').new.jinit_ABVector_0();
    }
    method createHashtable_0() {
        return JR.c('org::allbinary::util::ABHashtable').new.jinit_ABHashtable_0();
    }
    method createHashMap_0() {
        return JR.c('org::allbinary::util::ABHashMap').new.jinit_ABHashMap_0();
    }
}


JR.register('org::allbinary::logic::StdUtil', org::allbinary::logic::StdUtil);

