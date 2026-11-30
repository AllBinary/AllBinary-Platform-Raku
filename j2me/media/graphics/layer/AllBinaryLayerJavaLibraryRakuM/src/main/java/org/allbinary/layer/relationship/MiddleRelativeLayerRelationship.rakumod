# Generated Code Do Not Modify
# package org.allbinary.layer.relationship
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::relationship::RelativeLayerRelationship;
my $jci_MiddleRelativeLayerRelationship;

class org::allbinary::layer::relationship::MiddleRelativeLayerRelationship is org::allbinary::layer::relationship::RelativeLayerRelationship {

    submethod TWEAK() { $jci_MiddleRelativeLayerRelationship or org::allbinary::layer::relationship::MiddleRelativeLayerRelationship.jclinit; }

    method jclinit() {
        return if $jci_MiddleRelativeLayerRelationship;
        $jci_MiddleRelativeLayerRelationship = True;
        org::allbinary::layer::relationship::RelativeLayerRelationship.jclinit;
    }

    method initFields_MiddleRelativeLayerRelationship() {
        self;
    }
    method jinit_MiddleRelativeLayerRelationship_1($layer is copy) {
        self.jinit_RelativeLayerRelationship_3($layer, JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($layer.getHalfWidth_0(), $layer.getHalfHeight_0()), JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0());
        self.initFields_MiddleRelativeLayerRelationship();
        self;
    }
}


JR.register('org::allbinary::layer::relationship::MiddleRelativeLayerRelationship', org::allbinary::layer::relationship::MiddleRelativeLayerRelationship);

