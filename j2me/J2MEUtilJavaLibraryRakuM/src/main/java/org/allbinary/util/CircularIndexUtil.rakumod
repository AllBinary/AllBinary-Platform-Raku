# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_CircularIndexUtil;
my $jsf_CircularIndexUtil__NULL_CIRCULAR_INDEX_UTIL = Any;

class org::allbinary::util::CircularIndexUtil is java::lang::Object {
    has $.jf_index is rw = 0;
    has $.jf_lastIndex is rw = 0;
    has $.jf_size is rw = 0;

    submethod TWEAK() { $jci_CircularIndexUtil or org::allbinary::util::CircularIndexUtil.jclinit; }

    method jclinit() {
        return if $jci_CircularIndexUtil;
        $jci_CircularIndexUtil = True;
        $jsf_CircularIndexUtil__NULL_CIRCULAR_INDEX_UTIL = JR.c('org::allbinary::util::CircularIndexUtil').new.jinit_CircularIndexUtil_2(0, 0);
    }
    method jsget_NULL_CIRCULAR_INDEX_UTIL() is rw { $jci_CircularIndexUtil or org::allbinary::util::CircularIndexUtil.jclinit; $jsf_CircularIndexUtil__NULL_CIRCULAR_INDEX_UTIL }

    method initFields_CircularIndexUtil() {
        $!jf_index = 0;
        $!jf_lastIndex = 0;
        $!jf_size = 0;
        self;
    }
    method jinit_CircularIndexUtil_2($index is copy, $size is copy) {
        self.jinit_Object_0();
        self.initFields_CircularIndexUtil();
        self.setSize_1($size);
        self.setIndex_1($index);
        self;
    }
    method next_0() {
        if (($!jf_index >= $!jf_lastIndex)) {
            $!jf_index = 0;
        } else {
            JR.inc('INT', $!jf_index, 1);
        }
        return $!jf_index;
    }
    method previous_0() {
        if (($!jf_index < 1)) {
            $!jf_index = $!jf_lastIndex;
        } else {
            JR.inc('INT', $!jf_index, -1);
        }
        return $!jf_index;
    }
    method setIndex_1($index is copy) {
        if (($index > $!jf_lastIndex)) {
            return;
        }
        $!jf_index = $index;
    }
    method getIndex_0() {
        return $!jf_index;
    }
    method createInstance_1($max is copy) {
        $jci_CircularIndexUtil or org::allbinary::util::CircularIndexUtil.jclinit;
        return JR.c('org::allbinary::util::CircularIndexUtil').new.jinit_CircularIndexUtil_2(0, $max);
    }
    method createInstanceAt_2($index is copy, $max is copy) {
        $jci_CircularIndexUtil or org::allbinary::util::CircularIndexUtil.jclinit;
        return JR.c('org::allbinary::util::CircularIndexUtil').new.jinit_CircularIndexUtil_2($index, $max);
    }
    method setSize_1($size is copy) {
        $!jf_size = $size;
        $!jf_lastIndex = JR.i32($size - 1);
        $!jf_index = 0;
    }
    method getSize_0() {
        return $!jf_size;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL).appendint_1($!jf_index).append_1('lastIndex: ').appendint_1($!jf_lastIndex).append_1('size: ').appendint_1($!jf_size).toString_0();
    }
}


JR.register('org::allbinary::util::CircularIndexUtil', org::allbinary::util::CircularIndexUtil);

