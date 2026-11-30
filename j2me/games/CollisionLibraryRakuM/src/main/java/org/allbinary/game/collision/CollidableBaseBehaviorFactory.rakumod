# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableBaseBehaviorFactoryInterface;
my $jci_CollidableBaseBehaviorFactory;

class org::allbinary::game::collision::CollidableBaseBehaviorFactory is java::lang::Object does org::allbinary::game::collision::CollidableBaseBehaviorFactoryInterface {

    submethod TWEAK() { $jci_CollidableBaseBehaviorFactory or org::allbinary::game::collision::CollidableBaseBehaviorFactory.jclinit; }

    method jclinit() {
        return if $jci_CollidableBaseBehaviorFactory;
        $jci_CollidableBaseBehaviorFactory = True;
    }

    method initFields_CollidableBaseBehaviorFactory() {
        self;
    }

    method jinit_CollidableBaseBehaviorFactory_0() {
        self.jinit_Object_0();
        self.initFields_CollidableBaseBehaviorFactory();
        self;
    }
    method createBehavior_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::game::collision::CollidableBaseBehaviorFactory', org::allbinary::game::collision::CollidableBaseBehaviorFactory);

