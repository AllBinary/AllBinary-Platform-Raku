# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::collision::CollidableBaseBehaviorFactory;
my $jci_CollidableNeverCollideBehaviorFactory;
my $jsf_CollidableNeverCollideBehaviorFactory__instanceC = Any;

class org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory is org::allbinary::game::collision::CollidableBaseBehaviorFactory {
    has $.jf_instance is rw = Any;

    submethod TWEAK() { $jci_CollidableNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory.jclinit; }

    method jclinit() {
        return if $jci_CollidableNeverCollideBehaviorFactory;
        $jci_CollidableNeverCollideBehaviorFactory = True;
        org::allbinary::game::collision::CollidableBaseBehaviorFactory.jclinit;
        $jsf_CollidableNeverCollideBehaviorFactory__instanceC = JR.c('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory').new.jinit_CollidableNeverCollideBehaviorFactory_0();
    }
    method jsget_instanceC() is rw { $jci_CollidableNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory.jclinit; $jsf_CollidableNeverCollideBehaviorFactory__instanceC }

    method initFields_CollidableNeverCollideBehaviorFactory() {
        $!jf_instance = JR.c('org::allbinary::game::collision::CollidableNeverCollideBehavior').new.jinit_CollidableNeverCollideBehavior_1(False);
        self;
    }

    method jinit_CollidableNeverCollideBehaviorFactory_0() {
        self.jinit_CollidableBaseBehaviorFactory_0();
        self.initFields_CollidableNeverCollideBehaviorFactory();
        self;
    }
    method getInstance_0() {
        $jci_CollidableNeverCollideBehaviorFactory or org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory.jclinit;
        return $jsf_CollidableNeverCollideBehaviorFactory__instanceC;
    }
    method createBehavior_0() {
        return $!jf_instance;
    }
}


JR.register('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory', org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory);

