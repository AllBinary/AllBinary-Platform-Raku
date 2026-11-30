# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameFeatureFactory;
my $jsf_GameFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::GameFeatureFactory is java::lang::Object {
    has $.jf_SOUND is rw = Any;
    has $.jf_MUSIC is rw = Any;
    has $.jf_SCREEN_SHAKE is rw = Any;
    has $.jf_POST_IMAGE_LOADING_MODIFICATION is rw = Any;
    has $.jf_HEALTH_BARS is rw = Any;
    has $.jf_DAMAGE_FLOATERS is rw = Any;
    has $.jf_GAME_INPUT_LAYER_PROCESSOR is rw = Any;
    has $.jf_ARTIFICIAL_INTELLEGENCE_PROCESSOR is rw = Any;
    has $.jf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR is rw = Any;
    has $.jf_TICKABLE_LAYER_PROCESSOR is rw = Any;
    has $.jf_CHEATING is rw = Any;
    has $.jf_DROPPED_ITEMS is rw = Any;
    has $.jf_DROPPED_ITEMS_FROM_DEATH is rw = Any;
    has $.jf_TEST_DESTROYED_LAYER_PROCESSOR is rw = Any;
    has $.jf_COLLISIONS_WITH_SOURCE is rw = Any;
    has $.jf_COLLISIONS_FORCED_TWO_DIMENSIONAL is rw = Any;

    submethod TWEAK() { $jci_GameFeatureFactory or org::allbinary::game::configuration::feature::GameFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureFactory;
        $jci_GameFeatureFactory = True;
        $jsf_GameFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').new.jinit_GameFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_GameFeatureFactory or org::allbinary::game::configuration::feature::GameFeatureFactory.jclinit; $jsf_GameFeatureFactory__instance }

    method initFields_GameFeatureFactory() {
        $!jf_SOUND = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Sound');
        $!jf_MUSIC = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Music');
        $!jf_SCREEN_SHAKE = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Screen Shake');
        $!jf_POST_IMAGE_LOADING_MODIFICATION = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Post Image Loading Modification (Scaling, Rotation, or Other)');
        $!jf_HEALTH_BARS = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Health Bars');
        $!jf_DAMAGE_FLOATERS = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Damage Floaters');
        $!jf_GAME_INPUT_LAYER_PROCESSOR = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Game Input Layer Processor');
        $!jf_ARTIFICIAL_INTELLEGENCE_PROCESSOR = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Artificial Intelligence Layer Processor');
        $!jf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Collidable Interface Layer Processor');
        $!jf_TICKABLE_LAYER_PROCESSOR = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Tickable Layer Processor');
        $!jf_CHEATING = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Cheating');
        $!jf_DROPPED_ITEMS = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Drops');
        $!jf_DROPPED_ITEMS_FROM_DEATH = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Drops from Dead');
        $!jf_TEST_DESTROYED_LAYER_PROCESSOR = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Destroyed Layer Processor');
        $!jf_COLLISIONS_WITH_SOURCE = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Allow Collisions With Source');
        $!jf_COLLISIONS_FORCED_TWO_DIMENSIONAL = JR.c('org::allbinary::game::configuration::feature::GameFeature').new.jinit_GameFeature_1('Collisions Forced Two Dimensional');
        self;
    }
    method getInstance_0() {
        $jci_GameFeatureFactory or org::allbinary::game::configuration::feature::GameFeatureFactory.jclinit;
        return $jsf_GameFeatureFactory__instance;
    }
    method jinit_GameFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameFeatureFactory();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureFactory', org::allbinary::game::configuration::feature::GameFeatureFactory);

