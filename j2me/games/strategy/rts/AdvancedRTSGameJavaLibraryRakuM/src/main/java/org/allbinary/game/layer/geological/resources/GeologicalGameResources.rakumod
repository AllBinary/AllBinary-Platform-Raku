# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::resources::BasicGameResources;
my $jci_GeologicalGameResources;
my $jsf_GeologicalGameResources__instance = Any;

class org::allbinary::game::layer::geological::resources::GeologicalGameResources is org::allbinary::game::layer::resources::BasicGameResources {

    submethod TWEAK() { $jci_GeologicalGameResources or org::allbinary::game::layer::geological::resources::GeologicalGameResources.jclinit; }

    method jclinit() {
        return if $jci_GeologicalGameResources;
        $jci_GeologicalGameResources = True;
        org::allbinary::game::layer::resources::BasicGameResources.jclinit;
        $jsf_GeologicalGameResources__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GeologicalGameResources or org::allbinary::game::layer::geological::resources::GeologicalGameResources.jclinit; $jsf_GeologicalGameResources__instance }

    method initFields_GeologicalGameResources() {
        self;
    }
    method getInstance_0() {
        $jci_GeologicalGameResources or org::allbinary::game::layer::geological::resources::GeologicalGameResources.jclinit;
        if ((JR.same($jsf_GeologicalGameResources__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GeologicalGameResources__instance = JR.c('org::allbinary::game::layer::geological::resources::GeologicalGameResources').new.jinit_GeologicalGameResources_0();
        }
        return $jsf_GeologicalGameResources__instance;
    }
    method jinit_GeologicalGameResources_0() {
        self.jinit_BasicGameResources_0();
        self.initFields_GeologicalGameResources();
        my $ROOT = '/resource';
        my $SMALL = '_20_by_20.png';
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


JR.register('org::allbinary::game::layer::geological::resources::GeologicalGameResources', org::allbinary::game::layer::geological::resources::GeologicalGameResources);

