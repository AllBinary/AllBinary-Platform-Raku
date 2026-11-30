# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::resources::BasicGameResources;
my $jci_Unit3DecalGameResources;
my $jsf_Unit3DecalGameResources__instance = Any;

class org::allbinary::game::layer::unit::Unit3DecalGameResources is org::allbinary::game::layer::resources::BasicGameResources {

    submethod TWEAK() { $jci_Unit3DecalGameResources or org::allbinary::game::layer::unit::Unit3DecalGameResources.jclinit; }

    method jclinit() {
        return if $jci_Unit3DecalGameResources;
        $jci_Unit3DecalGameResources = True;
        org::allbinary::game::layer::resources::BasicGameResources.jclinit;
        $jsf_Unit3DecalGameResources__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_Unit3DecalGameResources or org::allbinary::game::layer::unit::Unit3DecalGameResources.jclinit; $jsf_Unit3DecalGameResources__instance }

    method initFields_Unit3DecalGameResources() {
        self;
    }
    method getInstance_0() {
        $jci_Unit3DecalGameResources or org::allbinary::game::layer::unit::Unit3DecalGameResources.jclinit;
        if ((JR.same($jsf_Unit3DecalGameResources__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_Unit3DecalGameResources__instance = JR.c('org::allbinary::game::layer::unit::Unit3DecalGameResources').new.jinit_Unit3DecalGameResources_0();
        }
        return $jsf_Unit3DecalGameResources__instance;
    }
    method jinit_Unit3DecalGameResources_0() {
        self.jinit_BasicGameResources_0();
        self.initFields_Unit3DecalGameResources();
        my $ROOT = '/unit_decal';
        my $SMALL = '_40_by_40.png';
        my $MEDIUM = $SMALL;
        my $SIZE_FOUR = $SMALL;
        my $SIZE_FIVE = $SMALL;
        my $SIZE_SIX = $SMALL;
        my $SIZE = [$SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX,];
        self.org::allbinary::game::layer::resources::BasicGameResources::init_2($ROOT, $SIZE);
        self;
    }
    method append_2($ROOT is copy, $sizeString is copy) {
        self.org::allbinary::game::layer::resources::BasicGameResources::append_2($ROOT, $sizeString);
    }
    method getString_0() {
        if (JR.c('org::allbinary::AndroidUtil').isAndroid_0()) {
            return JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').getInstance_0().getStringForFeature_1(JR.c('org::allbinary::game::configuration::feature::GraphicsFeatureFactory').getInstance_0().jf_SPRITE_QUARTER_ROTATION_GRAPHICS);
        } else {
            return self.org::allbinary::game::layer::resources::BasicGameResources::getString_0();
        }
    }
}


JR.register('org::allbinary::game::layer::unit::Unit3DecalGameResources', org::allbinary::game::layer::unit::Unit3DecalGameResources);

