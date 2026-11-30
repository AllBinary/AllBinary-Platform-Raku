# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_OnDemandResourcesFactory;

class org::allbinary::game::layer::resources::OnDemandResourcesFactory is java::lang::Object {

    submethod TWEAK() { $jci_OnDemandResourcesFactory or org::allbinary::game::layer::resources::OnDemandResourcesFactory.jclinit; }

    method jclinit() {
        return if $jci_OnDemandResourcesFactory;
        $jci_OnDemandResourcesFactory = True;
    }

    method initFields_OnDemandResourcesFactory() {
        self;
    }

    method jinit_OnDemandResourcesFactory_0() {
        self.jinit_Object_0();
        self.initFields_OnDemandResourcesFactory();
        self;
    }
    method size_0() {
        return 0;
    }
    method remove_1($layerId is copy) {
        return JR.c('org::allbinary::game::layer::resources::OnDemandResources').jsget_NULL_ON_DEMAND_RESOURCES;
    }
}


JR.register('org::allbinary::game::layer::resources::OnDemandResourcesFactory', org::allbinary::game::layer::resources::OnDemandResourcesFactory);

