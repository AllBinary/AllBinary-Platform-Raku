# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AdvancedRTSGameLayer;
my $jci_WaypointLayer;

class org::allbinary::game::layer::waypoint::WaypointLayer is org::allbinary::game::layer::AdvancedRTSGameLayer {

    submethod TWEAK() { $jci_WaypointLayer or org::allbinary::game::layer::waypoint::WaypointLayer.jclinit; }

    method jclinit() {
        return if $jci_WaypointLayer;
        $jci_WaypointLayer = True;
        org::allbinary::game::layer::AdvancedRTSGameLayer.jclinit;
    }

    method initFields_WaypointLayer() {
        self;
    }
    method jinit_WaypointLayer_10($remoteInfo is copy, $parentLayer is copy, $groupInterface is copy, $rootName is copy, $name is copy, $animationInterfaceFactoryInterface is copy, $proceduralAnimationInterfaceFactoryInterface is copy, $rectangle is copy, $x is copy, $y is copy) {
        self.jinit_AdvancedRTSGameLayer_18($remoteInfo, $parentLayer, JR.c('org::allbinary::game::layer::AdvancedRTSProperties').createProperties_0(), $groupInterface, $rootName, $name, JR.c('org::allbinary::game::health::Health').new.jinit_Health_1(1000), JR.c('org::allbinary::game::input::form::NullRTSFormInputFactory').getInstance_0(), $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $animationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, JR.c('org::allbinary::game::view::TileLayerPositionIntoViewPosition').new.jinit_TileLayerPositionIntoViewPosition_0());
        self.initFields_WaypointLayer();
        self.setCollidableInferface_1(JR.c('org::allbinary::game::layer::waypoint::CollidableWaypointBehavior').new.jinit_CollidableWaypointBehavior_1(True));
        self.getWaypointBehavior_0().setWaypoint_1(JR.c('org::allbinary::game::layer::waypoint::Waypoint').new.jinit_Waypoint_2(self, JR.c('org::allbinary::media::audio::AttackSound').getInstance_0()));
        self.setAnimationInterface_1(self.jf_indexedButShouldBeRotationAnimationInterface);
        self;
    }
    method construct_1($rtsPlayerLayerInterface is copy) {
        self.jf_percentCompleteP = 100;
        self.initVisibility_1($rtsPlayerLayerInterface);
    }
    method paint_1($graphics is copy) {
        if (self.isVisible_0()) {
            self.org::allbinary::game::layer::AdvancedRTSGameLayer::paint_1($graphics);
        }
    }
    method processTick_1($allBinaryLayerManager is copy) {
        {
            self.jf_indexedButShouldBeRotationAnimationInterface.nextFrame_0();
            CATCH { default {
                my $jcaughtN79848 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79848, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79848;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'processTick', $e);
                } else {
                    JR.throw($jcaughtN79848);
                }
            } }
        }
    }
    method damage_2($damage is copy, $damageType is copy) {
    }
    method getDamage_1($damageType is copy) {
        return 0;
    }
    method setDestroyed_1($destroyed is copy) {
        self.org::allbinary::game::layer::AdvancedRTSGameLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            JR.c('org::allbinary::game::layer::waypoint::WaypointCellPositionHistory').getInstance_0().removeLayer_1(self);
        }
    }
    method getType_0() {
        return JR.c('org::allbinary::game::layer::waypoint::WaypointLayer').getStaticType_0();
    }
    method getStaticType_0() {
        $jci_WaypointLayer or org::allbinary::game::layer::waypoint::WaypointLayer.jclinit;
        return 4;
    }
    method isSelfUpgradeable_0() {
        return False;
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointLayer', org::allbinary::game::layer::waypoint::WaypointLayer);

