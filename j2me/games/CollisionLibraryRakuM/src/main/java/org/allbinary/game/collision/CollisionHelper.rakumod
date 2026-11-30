# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_CollisionHelper;

class org::allbinary::game::collision::CollisionHelper is java::lang::Object {
    has $.jf_sourceLayerInterface is rw = Any;

    submethod TWEAK() { $jci_CollisionHelper or org::allbinary::game::collision::CollisionHelper.jclinit; }

    method jclinit() {
        return if $jci_CollisionHelper;
        $jci_CollisionHelper = True;
    }

    method initFields_CollisionHelper() {
        self;
    }
    method jinit_CollisionHelper_1($sourceLayerInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CollisionHelper();
        $!jf_sourceLayerInterface = $sourceLayerInterface;
        self;
    }
    method isCollidable_1($layerInterface is copy) {
        return True;
    }
    method getOwnerLayerInterface_0() {
        return $!jf_sourceLayerInterface;
    }
    method setOwnerLayerInterface_1($sourceLayerInterface is copy) {
        $!jf_sourceLayerInterface = $sourceLayerInterface;
    }
}


JR.register('org::allbinary::game::collision::CollisionHelper', org::allbinary::game::collision::CollisionHelper);

