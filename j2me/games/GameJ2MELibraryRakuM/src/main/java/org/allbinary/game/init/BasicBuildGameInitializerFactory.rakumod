# Generated Code Do Not Modify
# package org.allbinary.game.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::init::GameInitializationInterfaceFactoryInterface;
my $jci_BasicBuildGameInitializerFactory;
my $jsf_BasicBuildGameInitializerFactory__NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = Any;

class org::allbinary::game::init::BasicBuildGameInitializerFactory is java::lang::Object does org::allbinary::game::init::GameInitializationInterfaceFactoryInterface {

    submethod TWEAK() { $jci_BasicBuildGameInitializerFactory or org::allbinary::game::init::BasicBuildGameInitializerFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicBuildGameInitializerFactory;
        $jci_BasicBuildGameInitializerFactory = True;
        $jsf_BasicBuildGameInitializerFactory__NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = JR.c('org::allbinary::game::init::BasicBuildGameInitializerFactory').new.jinit_BasicBuildGameInitializerFactory_0();
    }
    method jsget_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY() is rw { $jci_BasicBuildGameInitializerFactory or org::allbinary::game::init::BasicBuildGameInitializerFactory.jclinit; $jsf_BasicBuildGameInitializerFactory__NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY }

    method initFields_BasicBuildGameInitializerFactory() {
        self;
    }

    method jinit_BasicBuildGameInitializerFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicBuildGameInitializerFactory();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::game::init::BaseGameInitialization').jsget_NULL_BASE_GAME_INITIALIZATION;
    }
}


JR.register('org::allbinary::game::init::BasicBuildGameInitializerFactory', org::allbinary::game::init::BasicBuildGameInitializerFactory);

