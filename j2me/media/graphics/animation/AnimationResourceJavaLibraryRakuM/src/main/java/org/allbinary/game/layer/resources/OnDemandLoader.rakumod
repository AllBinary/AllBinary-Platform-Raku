# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_OnDemandLoader;

class org::allbinary::game::layer::resources::OnDemandLoader is java::lang::Object {
    has $.jf_onDemandResourcesFactory is rw = Any;
    has $.jf_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory is rw = Any;
    has $.jf_resourceAnimationInterfaceFactoryInterfaceFactory is rw = Any;

    submethod TWEAK() { $jci_OnDemandLoader or org::allbinary::game::layer::resources::OnDemandLoader.jclinit; }

    method jclinit() {
        return if $jci_OnDemandLoader;
        $jci_OnDemandLoader = True;
    }

    method initFields_OnDemandLoader() {
        self;
    }
    method jinit_OnDemandLoader_3($onDemandResourcesFactory is copy, $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory is copy, $resourceAnimationInterfaceFactoryInterfaceFactory is copy) {
        self.jinit_Object_0();
        self.initFields_OnDemandLoader();
        $!jf_onDemandResourcesFactory = $onDemandResourcesFactory;
        $!jf_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = $gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory;
        $!jf_resourceAnimationInterfaceFactoryInterfaceFactory = $resourceAnimationInterfaceFactoryInterfaceFactory;
        self;
    }
    method init_3($imageCache is copy, $level is copy, $loadingString is copy) {
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ALL)) {
            if ($!jf_resourceAnimationInterfaceFactoryInterfaceFactory.isInitialized_0()) {
                return;
            }
            self.initAll_2($imageCache, $loadingString);
        } elsif (($level != $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0())) {
            my $layerPlacementInterfaceBasicArrayListFactoryInterface = $!jf_gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory.getInstance_1($level);
            self.initLevel_4($layerPlacementInterfaceBasicArrayListFactoryInterface, $imageCache, $level, $loadingString);
        }
    }
    method initAll_2($imageCache is copy, $loadingString is copy) {
        my $index = 0;
        my $portion = 120;
        my $onDemandResources = Any;
        {
            my $onDemandIndex = $!jf_onDemandResourcesFactory.size_0();
            loop (; (JR.inc('INT', $onDemandIndex, -1) >= 0); ) {
            $onDemandResources = $!jf_onDemandResourcesFactory.remove_1($onDemandIndex);
            if ((!JR.same($onDemandResources, JR.c('org::allbinary::game::layer::resources::OnDemandResources').jsget_NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources.initAt_5($imageCache, $!jf_resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index);
            }
        }
        }
    }
    method initLevel_4($layerPlacementInterfaceBasicArrayListFactoryInterface is copy, $imageCache is copy, $level is copy, $loadingString is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $portion = 120;
        my $index = 0;
        my $onDemandArray = $layerPlacementInterfaceBasicArrayListFactoryInterface.getOnDemandResources_0();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonStrings.jf_START).appendint_1($onDemandArray.elems).toString_0(), self, 'initLevel');
        my $onDemandResources = Any;
        {
            my $onDemandIndex = $onDemandArray.elems;
            loop (; (JR.inc('INT', $onDemandIndex, -1) >= 0); ) {
            $onDemandResources = $!jf_onDemandResourcesFactory.remove_1($onDemandArray[$onDemandIndex]);
            if ((!JR.same($onDemandResources, JR.c('org::allbinary::game::layer::resources::OnDemandResources').jsget_NULL_ON_DEMAND_RESOURCES))) {
                $index = $onDemandResources.initAt_5($imageCache, $!jf_resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index);
            }
        }
        }
    }
}


JR.register('org::allbinary::game::layer::resources::OnDemandLoader', org::allbinary::game::layer::resources::OnDemandLoader);

