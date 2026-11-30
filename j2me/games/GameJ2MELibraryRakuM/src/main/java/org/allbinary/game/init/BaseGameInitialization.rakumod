# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::init::GameInitializationInterface;
my $jci_BaseGameInitialization;
my $jsf_BaseGameInitialization__NULL_BASE_GAME_INITIALIZATION = Any;

class org::allbinary::game::init::BaseGameInitialization is java::lang::Object does org::allbinary::game::init::GameInitializationInterface {
    has $.jf_resourceInitializationArray is rw = Any;
    has $.jf_portion is rw = 0;
    has $.jf_initialized is rw = False;
    has $.jf_EARLY_RESOURCES is rw = 0;
    has $.jf_GAME_RESOURCES is rw = 0;
    has $.jf_EARLY_CHANGABLE_RESOURCES is rw = 0;
    has $.jf_GAME_CHANGABLE_RESOURCES is rw = 0;
    has $.jf_gameInitialized is rw = False;
    has $.jf_allLoaded is rw = False;

    submethod TWEAK() { $jci_BaseGameInitialization or org::allbinary::game::init::BaseGameInitialization.jclinit; }

    method jclinit() {
        return if $jci_BaseGameInitialization;
        $jci_BaseGameInitialization = True;
        $jsf_BaseGameInitialization__NULL_BASE_GAME_INITIALIZATION = JR.c('org::allbinary::game::init::BaseGameInitialization').new.jinit_BaseGameInitialization_2(JR.newArray(0, Any), 0);
    }
    method jsget_NULL_BASE_GAME_INITIALIZATION() is rw { $jci_BaseGameInitialization or org::allbinary::game::init::BaseGameInitialization.jclinit; $jsf_BaseGameInitialization__NULL_BASE_GAME_INITIALIZATION }

    method initFields_BaseGameInitialization() {
        $!jf_EARLY_RESOURCES = 0;
        $!jf_GAME_RESOURCES = 1;
        $!jf_EARLY_CHANGABLE_RESOURCES = 2;
        $!jf_GAME_CHANGABLE_RESOURCES = 3;
        self;
    }
    method jinit_BaseGameInitialization_2($resourceInitializationArray is copy, $portion is copy) {
        self.jinit_Object_0();
        self.initFields_BaseGameInitialization();
        $!jf_resourceInitializationArray = $resourceInitializationArray;
        $!jf_portion = $portion;
        self;
    }
    method initKey_1($portion is copy) {
    }
    method initKeyMapping_2($abeClientInformation is copy, $portion is copy) {
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_INPUT_MAPPING)) {
            JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().init_1($abeClientInformation);
            JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().addNormalPortion_2(50, 'Game Keys');
            JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().remove_1(JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0().jf_INPUT_MAPPING);
        }
    }
    method init_3($abeClientInformation is copy, $commandListener is copy, $level is copy) {
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if (((!self.isInitialized_0()) && ((($level == $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0()) || ($level == $resourceLoadingLevelFactory.jf_LOAD_EARLY.getLevel_0()))))) {
            my $localPortion = 40;
            if (($level == $resourceLoadingLevelFactory.jf_LOAD_EARLY.getLevel_0())) {
                $localPortion = 8;
            }
            self.setInitialized_1(True);
            self.initKey_1(self.getPortion_0());
            self.initKeyMapping_2($abeClientInformation, self.getPortion_0());
            JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().init_0();
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $progressCanvas.addNormalPortion_2($localPortion, 'Game Key Events');
            JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().init_1(JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
            JR.c('org::allbinary::input::motion::button::CancelTouchButtonInputFactory').getInstance_0();
            $progressCanvas.addNormalPortion_2($localPortion, 'Touch Input');
            JR.c('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput').getInstance_0().init_0();
            $progressCanvas.addNormalPortion_2($localPortion, 'Motion Input');
            JR.c('org::allbinary::image::GameFeatureImageCacheFactory').init_0();
            $progressCanvas.addNormalPortion_2($localPortion, 'Image Cache');
            $!jf_resourceInitializationArray[$!jf_EARLY_RESOURCES].init_0();
        }
    }
    method resourceInitialization_1($level is copy) {
        my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
        if ((self.resourceAnimationChange_0() && ($level == $resourceLoadingLevelFactory.jf_LOAD_EARLY.getLevel_0()))) {
            self.clearResources_0();
            $!jf_resourceInitializationArray[$!jf_EARLY_CHANGABLE_RESOURCES].init_0();
        }
        if ((self.resourceAnimationChange_0() && ($level == $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0()))) {
            if ($!jf_allLoaded) {
                self.clearResources_0();
            }
            if ((JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().getList_0().size_0() == 0)) {
                $!jf_resourceInitializationArray[$!jf_EARLY_CHANGABLE_RESOURCES].init_0();
            }
            $!jf_resourceInitializationArray[$!jf_GAME_CHANGABLE_RESOURCES].init_0();
            $!jf_allLoaded = True;
        }
    }
    method resourceAnimationChange_0() {
        my $changedGameFeatureListener = JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0();
        my $gameConfigurationCentral = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0();
        if ($changedGameFeatureListener.isChangedGameConfiguration_1($gameConfigurationCentral.jf_SCALE)) {
            return True;
        }
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_STATIC)) {
            return True;
        }
        return False;
    }
    method clearResources_0() {
        $!jf_allLoaded = False;
        JR.c('org::allbinary::image::GameFeatureImageCacheFactory').releaseAll_0();
        my $featuredAnimationInterfaceFactoryInterfaceFactory = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0();
        $featuredAnimationInterfaceFactoryInterfaceFactory.clear_0();
        JR.c('org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory').getInstance_0().clear_0();
    }
    method setGameInitialized_1($gameInitialized is copy) {
        $!jf_gameInitialized = $gameInitialized;
    }
    method isGameInitialized_0() {
        return $!jf_gameInitialized;
    }
    method getPortion_0() {
        return $!jf_portion;
    }
    method setInitialized_1($initialized is copy) {
        $!jf_initialized = $initialized;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
}


JR.register('org::allbinary::game::init::BaseGameInitialization', org::allbinary::game::init::BaseGameInitialization);

