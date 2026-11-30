# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollisionHelper;
my $jci_SourceCollisionHelper;

class org::allbinary::game::collision::SourceCollisionHelper is org::allbinary::game::collision::CollisionHelper {

    submethod TWEAK() { $jci_SourceCollisionHelper or org::allbinary::game::collision::SourceCollisionHelper.jclinit; }

    method jclinit() {
        return if $jci_SourceCollisionHelper;
        $jci_SourceCollisionHelper = True;
        org::allbinary::game::collision::CollisionHelper.jclinit;
    }

    method initFields_SourceCollisionHelper() {
        self;
    }
    method jinit_SourceCollisionHelper_1($layerInterface is copy) {
        self.jinit_CollisionHelper_1($layerInterface);
        self.initFields_SourceCollisionHelper();
        self;
    }
    method isCollidable_1($layerInterface is copy) {
        if ((!JR.same(self.jf_sourceLayerInterface, $layerInterface))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::collision::SourceCollisionHelper', org::allbinary::game::collision::SourceCollisionHelper);

