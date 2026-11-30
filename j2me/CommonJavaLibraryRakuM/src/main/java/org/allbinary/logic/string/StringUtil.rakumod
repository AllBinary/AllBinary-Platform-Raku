# Generated Code Do Not Modify
# package org.allbinary.logic.string
use v6.d;
need JR;
need java::lang::Object;
my $jci_StringUtil;
my $jsf_StringUtil__instance = Any;

class org::allbinary::logic::string::StringUtil is java::lang::Object {
    has $.jf_INIT_STRING is rw = Any;
    has $.jf_NULL_STRING is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_ONE_EMPTY_STRING_ARRAY is rw = Any;
    has $.jf_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS is rw = Any;
    has $.jf_stringArray is rw = Any;

    submethod TWEAK() { $jci_StringUtil or org::allbinary::logic::string::StringUtil.jclinit; }

    method jclinit() {
        return if $jci_StringUtil;
        $jci_StringUtil = True;
        $jsf_StringUtil__instance = JR.c('org::allbinary::logic::string::StringUtil').new.jinit_StringUtil_0();
    }
    method jsget_instance() is rw { $jci_StringUtil or org::allbinary::logic::string::StringUtil.jclinit; $jsf_StringUtil__instance }

    method initFields_StringUtil() {
        $!jf_INIT_STRING = JR.newString('');
        $!jf_NULL_STRING = 'null';
        $!jf_EMPTY_STRING = '';
        $!jf_ONE_EMPTY_STRING_ARRAY = [$!jf_EMPTY_STRING,];
        $!jf_ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = JR.newArray2(0, 0, Any);
        $!jf_stringArray = JR.newArray(0, Any);
        self;
    }
    method getInstance_0() {
        $jci_StringUtil or org::allbinary::logic::string::StringUtil.jclinit;
        return $jsf_StringUtil__instance;
    }
    method jinit_StringUtil_0() {
        self.jinit_Object_0();
        self.initFields_StringUtil();
        self;
    }
    method getNonNull_1($string is copy) {
        return $string;
    }
    method getArrayInstance_0() {
        return $!jf_stringArray;
    }
    method count_2($string is copy, $aChar is copy) {
        my $count = 0;
        my $size = $string.length_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if (($string.charAt_1($index) == $aChar)) {
                JR.inc('INT', $count, 1);
            }
        }
        }
        return $count;
    }
    method toString_1($anyType is copy) {
        if ((($anyType).defined)) {
            return $anyType.toString_0();
        } else {
            return $!jf_NULL_STRING;
        }
    }
}


JR.register('org::allbinary::logic::string::StringUtil', org::allbinary::logic::string::StringUtil);

