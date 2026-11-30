# Generated Code Do Not Modify
# package org.allbinary.logic.util.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseCircularPool;

class org::allbinary::logic::util::cache::BaseCircularPool is java::lang::Object {
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_OBJECT_ARRAY is rw = Any;

    submethod TWEAK() { $jci_BaseCircularPool or org::allbinary::logic::util::cache::BaseCircularPool.jclinit; }

    method jclinit() {
        return if $jci_BaseCircularPool;
        $jci_BaseCircularPool = True;
    }

    method initFields_BaseCircularPool() {
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').jsget_NULL_CIRCULAR_INDEX_UTIL;
        $!jf_OBJECT_ARRAY = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT_ARRAY;
        self;
    }

    method jinit_BaseCircularPool_0() {
        self.jinit_Object_0();
        self.initFields_BaseCircularPool();
        self;
    }
    method getNextInstance_0() {
        my $anyType = $!jf_OBJECT_ARRAY[$!jf_circularIndexUtil.getIndex_0()];
        $!jf_circularIndexUtil.next_0();
        return $anyType;
    }
    method init_1($allBinaryObjectFactoryInterface is copy) {
        $!jf_circularIndexUtil.setIndex_1(0);
        my $size = $!jf_circularIndexUtil.getSize_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_OBJECT_ARRAY[$index] = $allBinaryObjectFactoryInterface.getInstance_0();
        }
        }
    }
    method getInstance_1($index is copy) {
        return $!jf_OBJECT_ARRAY[$index];
    }
}


JR.register('org::allbinary::logic::util::cache::BaseCircularPool', org::allbinary::logic::util::cache::BaseCircularPool);

