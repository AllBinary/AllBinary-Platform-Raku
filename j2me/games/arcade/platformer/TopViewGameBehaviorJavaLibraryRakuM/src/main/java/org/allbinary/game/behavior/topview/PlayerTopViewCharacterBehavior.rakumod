# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::TopViewCharacterBehavior;
my $jci_PlayerTopViewCharacterBehavior;

class org::allbinary::game::behavior::topview::PlayerTopViewCharacterBehavior is org::allbinary::game::behavior::topview::TopViewCharacterBehavior {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PlayerTopViewCharacterBehavior or org::allbinary::game::behavior::topview::PlayerTopViewCharacterBehavior.jclinit; }

    method jclinit() {
        return if $jci_PlayerTopViewCharacterBehavior;
        $jci_PlayerTopViewCharacterBehavior = True;
        org::allbinary::game::behavior::topview::TopViewCharacterBehavior.jclinit;
    }

    method initFields_PlayerTopViewCharacterBehavior() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_PlayerTopViewCharacterBehavior_0() {
        self.jinit_TopViewCharacterBehavior_0();
        self.initFields_PlayerTopViewCharacterBehavior();
        self;
    }
    method terrainEvent_6($layer is copy, $direction is copy, $x is copy, $y is copy, $geographicMapInterfaceArray is copy, $geographicMapCellPosition is copy) {
        JR.c('org::allbinary::game::tracking::TrackingEventHandler').getInstance_0().fireEvent_1(JR.c('org::allbinary::game::tracking::TrackingEventCircularStaticPool').getInstance_0().getNextInstance_1($layer));
    }
    method terrainMove_4($layer is copy, $geographicMapInterfaceArray is copy, $x is copy, $y is copy) {
        my $basicGeographicMapUtil = JR.c('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil').getInstance_0();
        $basicGeographicMapUtil.setPosition_3($geographicMapInterfaceArray, $x, $y);
    }
    method moveIfOnScreen_3($layer is copy, $ax is copy, $ay is copy) {
    }
    method isTiledLayerMoveable_3($terrainTiledLayer is copy, $x is copy, $y is copy) {
        return ((((JR.i32($terrainTiledLayer.getXP_0() + JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastWidth_0()) < $terrainTiledLayer.getWidth_0()) || ($x < 0))) && ((($terrainTiledLayer.getXP_0() > 0) || ($x > 0))));
    }
}


JR.register('org::allbinary::game::behavior::topview::PlayerTopViewCharacterBehavior', org::allbinary::game::behavior::topview::PlayerTopViewCharacterBehavior);

