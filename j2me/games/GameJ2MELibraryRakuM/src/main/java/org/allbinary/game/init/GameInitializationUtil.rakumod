# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInitializationUtil;
my $jsf_GameInitializationUtil__instance = Any;

class org::allbinary::game::init::GameInitializationUtil is java::lang::Object {
    has $.jf_EVENT is rw = Any;

    submethod TWEAK() { $jci_GameInitializationUtil or org::allbinary::game::init::GameInitializationUtil.jclinit; }

    method jclinit() {
        return if $jci_GameInitializationUtil;
        $jci_GameInitializationUtil = True;
        $jsf_GameInitializationUtil__instance = JR.c('org::allbinary::game::init::GameInitializationUtil').new.jinit_GameInitializationUtil_0();
    }
    method jsget_instance() is rw { $jci_GameInitializationUtil or org::allbinary::game::init::GameInitializationUtil.jclinit; $jsf_GameInitializationUtil__instance }

    method initFields_GameInitializationUtil() {
        $!jf_EVENT = JR.c('org::allbinary::game::configuration::event::GameInitializedEvent').new.jinit_GameInitializedEvent_1(self);
        self;
    }

    method jinit_GameInitializationUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameInitializationUtil();
        self;
    }
    method initDemo_3($abeClientInformation is copy, $canvas is copy, $gameInitializationInterfaceFactoryInterface is copy) {
        my $mainFeatureFactory = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1($mainFeatureFactory.jf_STATIC)) {
            my $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface.getInstance_0();
            my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
            if ($features.isFeature_1($mainFeatureFactory.jf_LOAD_ALL)) {
                self.initGame_3($abeClientInformation, $canvas, $gameInitializationInterfaceFactoryInterface);
            } elsif ($features.isFeature_1($mainFeatureFactory.jf_LOAD_ONDEMAND)) {
                my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
                $gameInitializationInterface.init_3($abeClientInformation, $canvas.getCustomCommandListener_0(), $resourceLoadingLevelFactory.jf_LOAD_EARLY.getLevel_0());
                $!jf_EVENT.setResourceLoadingLevel_1($resourceLoadingLevelFactory.jf_LOAD_EARLY);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Loading Feature Available'));
            }
            JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0().fireEvent_1($!jf_EVENT);
        }
    }
    method initGame_3($abeClientInformation is copy, $canvas is copy, $gameInitializationInterfaceFactoryInterface is copy) {
        if (JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().isChangedFeature_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_STATIC)) {
            my $gameInitializationInterface = $gameInitializationInterfaceFactoryInterface.getInstance_0();
            my $resourceLoadingLevelFactory = JR.c('org::allbinary::game::resource::ResourceLoadingLevelFactory').getInstance_0();
            $gameInitializationInterface.init_3($abeClientInformation, $canvas.getCustomCommandListener_0(), $resourceLoadingLevelFactory.jf_LOAD_ALL.getLevel_0());
            $!jf_EVENT.setResourceLoadingLevel_1($resourceLoadingLevelFactory.jf_LOAD_ALL);
            JR.c('org::allbinary::game::configuration::event::GameInitializedEventHandler').getInstance_0().fireEvent_1($!jf_EVENT);
            JR.c('org::allbinary::game::configuration::event::ChangedGameFeatureListener').getInstance_0().remove_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_STATIC);
        }
    }
    method getInstance_0() {
        $jci_GameInitializationUtil or org::allbinary::game::init::GameInitializationUtil.jclinit;
        return $jsf_GameInitializationUtil__instance;
    }
}


JR.register('org::allbinary::game::init::GameInitializationUtil', org::allbinary::game::init::GameInitializationUtil);

