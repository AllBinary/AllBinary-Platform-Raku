# Generated Code Do Not Modify
# package org.allbinary.layer.relationship
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::RelativeRelationship;
my $jci_RelativeLayerRelationship;

class org::allbinary::layer::relationship::RelativeLayerRelationship is org::allbinary::graphics::RelativeRelationship {
    has $.jf_layer is rw = Any;

    submethod TWEAK() { $jci_RelativeLayerRelationship or org::allbinary::layer::relationship::RelativeLayerRelationship.jclinit; }

    method jclinit() {
        return if $jci_RelativeLayerRelationship;
        $jci_RelativeLayerRelationship = True;
        org::allbinary::graphics::RelativeRelationship.jclinit;
    }

    method initFields_RelativeLayerRelationship() {
        $!jf_layer = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        self;
    }
    method jinit_RelativeLayerRelationship_3($layer is copy, $point is copy, $typesAllowedList is copy) {
        self.jinit_RelativeRelationship_2($point, $typesAllowedList);
        self.initFields_RelativeLayerRelationship();
        $!jf_layer = $layer;
        self;
    }
    method getX_0() {
        return JR.arith('PLUS', $!jf_layer.getXP_0(), self.org::allbinary::graphics::RelativeRelationship::getX_0());
    }
    method getY_0() {
        return JR.arith('PLUS', $!jf_layer.getYP_0(), self.org::allbinary::graphics::RelativeRelationship::getY_0());
    }
    method getZ_0() {
        return JR.arith('PLUS', $!jf_layer.getZP_0(), self.org::allbinary::graphics::RelativeRelationship::getZ_0());
    }
}


JR.register('org::allbinary::layer::relationship::RelativeLayerRelationship', org::allbinary::layer::relationship::RelativeLayerRelationship);

