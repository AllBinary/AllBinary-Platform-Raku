# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_OnDemandResources;
my $jsf_OnDemandResources__NULL_ON_DEMAND_RESOURCES = Any;

class org::allbinary::game::layer::resources::OnDemandResources is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OnDemandResources or org::allbinary::game::layer::resources::OnDemandResources.jclinit; }

    method jclinit() {
        return if $jci_OnDemandResources;
        $jci_OnDemandResources = True;
        $jsf_OnDemandResources__NULL_ON_DEMAND_RESOURCES = JR.c('org::allbinary::game::layer::resources::OnDemandResources').new.jinit_OnDemandResources_0();
    }
    method jsget_NULL_ON_DEMAND_RESOURCES() is rw { $jci_OnDemandResources or org::allbinary::game::layer::resources::OnDemandResources.jclinit; $jsf_OnDemandResources__NULL_ON_DEMAND_RESOURCES }

    method initFields_OnDemandResources() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OnDemandResources_0() {
        self.jinit_Object_0();
        self.initFields_OnDemandResources();
        self;
    }
    method waitFor_0() {
    }
    method init_0() {
    }
    method initAt_5($imageCache is copy, $resourceAnimationInterfaceFactoryInterfaceFactory is copy, $portion is copy, $loadingString is copy, $index is copy) {
        return 0;
    }
}


JR.register('org::allbinary::game::layer::resources::OnDemandResources', org::allbinary::game::layer::resources::OnDemandResources);

