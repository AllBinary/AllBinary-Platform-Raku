# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseCircularPool;
my $jci_GPointCircularPool;

class org::allbinary::graphics::GPointCircularPool is org::allbinary::logic::util::cache::BaseCircularPool {

    submethod TWEAK() { $jci_GPointCircularPool or org::allbinary::graphics::GPointCircularPool.jclinit; }

    method jclinit() {
        return if $jci_GPointCircularPool;
        $jci_GPointCircularPool = True;
        org::allbinary::logic::util::cache::BaseCircularPool.jclinit;
    }

    method initFields_GPointCircularPool() {
        self;
    }
    method jinit_GPointCircularPool_1($size is copy) {
        self.jinit_BaseCircularPool_0();
        self.initFields_GPointCircularPool();
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($size);
        self.jf_OBJECT_ARRAY = JR.newArray($size, Any);
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            self.jf_OBJECT_ARRAY[$index] = JR.c('org::allbinary::graphics::CustomGPoint').getInstance3_2(0, 0);
        }
        }
        self;
    }
}


JR.register('org::allbinary::graphics::GPointCircularPool', org::allbinary::graphics::GPointCircularPool);

