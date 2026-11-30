# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::GameFeatureControlledInterface;
my $jci_ResourceRelativeRelationshipFactoryInterface;

role org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface does org::allbinary::game::configuration::feature::GameFeatureControlledInterface {
}

class org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ResourceRelativeRelationshipFactoryInterface;
        $jci_ResourceRelativeRelationshipFactoryInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface', org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface);
JR.register('org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface_jstatics', org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface_jstatics);
#jdeclare: getResourceRelativeRelationshipList_1 addResourceRelativeRelationship_2

