# Generated Code Do Not Modify
# package org.allbinary.game.collision.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryCollisionManager;
my $jsf_AllBinaryCollisionManager__allBinaryCollisionManager = Any;

class org::allbinary::game::collision::layer::AllBinaryCollisionManager is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryCollisionManager or org::allbinary::game::collision::layer::AllBinaryCollisionManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryCollisionManager;
        $jci_AllBinaryCollisionManager = True;
        $jsf_AllBinaryCollisionManager__allBinaryCollisionManager = JR.c('org::allbinary::game::collision::layer::AllBinaryCollisionManager').new.jinit_AllBinaryCollisionManager_0();
    }
    method jsget_allBinaryCollisionManager() is rw { $jci_AllBinaryCollisionManager or org::allbinary::game::collision::layer::AllBinaryCollisionManager.jclinit; $jsf_AllBinaryCollisionManager__allBinaryCollisionManager }

    method initFields_AllBinaryCollisionManager() {
        self;
    }
    method jinit_AllBinaryCollisionManager_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryCollisionManager();
        self;
    }
    method getInstance_0() {
        $jci_AllBinaryCollisionManager or org::allbinary::game::collision::layer::AllBinaryCollisionManager.jclinit;
        return $jsf_AllBinaryCollisionManager__allBinaryCollisionManager;
    }
    method process_3($layerManager is copy, $collidableInterfaceCompositeInterface is copy, $startIndex is copy) {
        my $size = $layerManager.getSize_0();
        {
            my $index = JR.i32($startIndex + 1);
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $collidableInterfaceCompositeInterface2 = $layerManager.getLayerAt_1($index);
            self.collide_3($layerManager, $collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2);
        }
        }
    }
    method collide_3($layerManager is copy, $collidableInterfaceCompositeInterface is copy, $collidableInterfaceCompositeInterface2 is copy) {
        my $collidableBase2 = $collidableInterfaceCompositeInterface2.getCollidableInferface_0();
        my $collidableBase = $collidableInterfaceCompositeInterface.getCollidableInferface_0();
        if ($collidableBase2.isCollidable_1($collidableInterfaceCompositeInterface)) {
            if ($collidableBase.isCollisionInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2)) {
                $collidableBase.collideInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface2);
                $collidableBase2.collideInterface_2($collidableInterfaceCompositeInterface, $collidableInterfaceCompositeInterface);
            }
        }
    }
}


JR.register('org::allbinary::game::collision::layer::AllBinaryCollisionManager', org::allbinary::game::collision::layer::AllBinaryCollisionManager);

