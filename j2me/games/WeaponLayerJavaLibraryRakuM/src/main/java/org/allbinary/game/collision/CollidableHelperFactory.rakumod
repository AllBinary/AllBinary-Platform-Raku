# Generated Code Do Not Modify
# package org.allbinary.game.collision
use v6.d;
need JR;
need java::lang::Object;
my $jci_CollidableHelperFactory;

class org::allbinary::game::collision::CollidableHelperFactory is java::lang::Object {

    submethod TWEAK() { $jci_CollidableHelperFactory or org::allbinary::game::collision::CollidableHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CollidableHelperFactory;
        $jci_CollidableHelperFactory = True;
    }

    method initFields_CollidableHelperFactory() {
        self;
    }

    method jinit_CollidableHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CollidableHelperFactory();
        self;
    }
    method getInstance_0() {
        $jci_CollidableHelperFactory or org::allbinary::game::collision::CollidableHelperFactory.jclinit;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_COLLISIONS_WITH_SOURCE)) {
            return JR.c('org::allbinary::game::collision::CollisionHelper').new.jinit_CollisionHelper_1(JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER);
        } else {
            return JR.c('org::allbinary::game::collision::SourceCollisionHelper').new.jinit_SourceCollisionHelper_1(JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER);
        }
    }
}


JR.register('org::allbinary::game::collision::CollidableHelperFactory', org::allbinary::game::collision::CollidableHelperFactory);

