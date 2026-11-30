# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableBaseBehaviorFactory;
my $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory;
my $jsf_CollidableAlwaysPickupNeverCollideBehaviorFactory__instanceC = Any;

class org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory is org::allbinary::game::collision::CollidableBaseBehaviorFactory {
    has $.jf_instance is rw = Any;

    submethod TWEAK() { $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit; }

    method jclinit() {
        return if $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory;
        $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory = True;
        org::allbinary::game::collision::CollidableBaseBehaviorFactory.jclinit;
        $jsf_CollidableAlwaysPickupNeverCollideBehaviorFactory__instanceC = JR.c('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory').new.jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0();
    }
    method jsget_instanceC() is rw { $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit; $jsf_CollidableAlwaysPickupNeverCollideBehaviorFactory__instanceC }

    method initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory() {
        $!jf_instance = JR.c('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior').new.jinit_CollidableAlwaysPickupNeverCollideBehavior_0();
        self;
    }

    method jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0() {
        self.jinit_CollidableBaseBehaviorFactory_0();
        self.initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
        self;
    }
    method getInstance_0() {
        $jci_CollidableAlwaysPickupNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit;
        return $jsf_CollidableAlwaysPickupNeverCollideBehaviorFactory__instanceC;
    }
    method createBehavior_0() {
        return $!jf_instance;
    }
}


JR.register('org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory', org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehaviorFactory);

