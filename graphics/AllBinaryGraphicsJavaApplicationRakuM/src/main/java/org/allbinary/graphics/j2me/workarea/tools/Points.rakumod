# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::j2me::workarea::tools::PointsInterface;
my $jci_Points;

class org::allbinary::graphics::j2me::workarea::tools::Points is java::lang::Object does org::allbinary::graphics::j2me::workarea::tools::PointsInterface {
    has $.jf_pointVector is rw = Any;

    submethod TWEAK() { $jci_Points or org::allbinary::graphics::j2me::workarea::tools::Points.jclinit; }

    method jclinit() {
        return if $jci_Points;
        $jci_Points = True;
    }

    method initFields_Points() {
        self;
    }
    method jinit_Points_0() {
        self.jinit_Object_0();
        self.initFields_Points();
        $!jf_pointVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method init_0() {
        $!jf_pointVector.clear_0();
    }
    method getPoints_0() {
        return $!jf_pointVector;
    }
    method addPoints_1($vector is copy) {
        $!jf_pointVector.addAll2_1($vector);
    }
    method isValid_0() {
        if (($!jf_pointVector.size_0() > 1)) {
            return True;
        } else {
            return False;
        }
    }
    method getSize_0() {
        return $!jf_pointVector.size_0();
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::Points', org::allbinary::graphics::j2me::workarea::tools::Points);

