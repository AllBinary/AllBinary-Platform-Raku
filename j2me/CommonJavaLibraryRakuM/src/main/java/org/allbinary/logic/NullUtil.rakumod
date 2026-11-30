# Generated Code Do Not Modify
# package org.allbinary.logic
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullUtil;
my $jsf_NullUtil__instance = Any;

class org::allbinary::logic::NullUtil is java::lang::Object {
    has $.jf_NULL_OBJECT is rw = Any;
    has $.jf_NULL_CLASS is rw = Any;
    has $.jf_NULL_OBJECT_ARRAY is rw = Any;
    has $.jf_NULL_CHAR_ARRAY is rw = Any;
    has $.jf_NULL_BYTE_ARRAY is rw = Any;
    has $.jf_NULL_SHORT_ARRAY_ARRAY is rw = Any;
    has $.jf_NULL_INT_ARRAY is rw = Any;
    has $.jf_NULL_INT_ARRAY_ARRAY is rw = Any;
    has $.jf_NULL_INT_ARRAY_ARRAY_ARRAY is rw = Any;
    has $.jf_NULL_FLOAT_ARRAY is rw = Any;

    submethod TWEAK() { $jci_NullUtil or org::allbinary::logic::NullUtil.jclinit; }

    method jclinit() {
        return if $jci_NullUtil;
        $jci_NullUtil = True;
        $jsf_NullUtil__instance = JR.c('org::allbinary::logic::NullUtil').new.jinit_NullUtil_0();
    }
    method jsget_instance() is rw { $jci_NullUtil or org::allbinary::logic::NullUtil.jclinit; $jsf_NullUtil__instance }

    method initFields_NullUtil() {
        $!jf_NULL_OBJECT = JR.c('java::lang::Object').new.jinit_Object_0();
        $!jf_NULL_CLASS = JR.getClass($!jf_NULL_OBJECT);
        $!jf_NULL_OBJECT_ARRAY = JR.newArray(0, Any);
        $!jf_NULL_CHAR_ARRAY = JR.newArray(0, 0);
        $!jf_NULL_BYTE_ARRAY = JR.newArray(0, 0);
        $!jf_NULL_SHORT_ARRAY_ARRAY = JR.newArray2(0, 0, 0);
        $!jf_NULL_INT_ARRAY = JR.newArray(0, 0);
        $!jf_NULL_INT_ARRAY_ARRAY = JR.newArray2(0, 0, 0);
        $!jf_NULL_INT_ARRAY_ARRAY_ARRAY = JR.newArray3(0, 0, 0, 0);
        $!jf_NULL_FLOAT_ARRAY = JR.newArray(0, 0e0);
        self;
    }

    method jinit_NullUtil_0() {
        self.jinit_Object_0();
        self.initFields_NullUtil();
        self;
    }
    method getInstance_0() {
        $jci_NullUtil or org::allbinary::logic::NullUtil.jclinit;
        return $jsf_NullUtil__instance;
    }
}


JR.register('org::allbinary::logic::NullUtil', org::allbinary::logic::NullUtil);

