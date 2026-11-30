# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::CollidableRTSBehavior;
need org::allbinary::game::layer::SteeringVisitor;
my $jci_CollidableUnitBehavior;
my $jci_CollidableUnitBehavior_SimpleSteeringVisitor;

class org::allbinary::game::layer::unit::CollidableUnitBehavior is org::allbinary::game::layer::CollidableRTSBehavior {
    has $.jf_layerPartialCellPositionsUtil is rw = Any;
    has $.jf_simpleSteeringVisitor is rw = Any;

    submethod TWEAK() { $jci_CollidableUnitBehavior or org::allbinary::game::layer::unit::CollidableUnitBehavior.jclinit; }

    method jclinit() {
        return if $jci_CollidableUnitBehavior;
        $jci_CollidableUnitBehavior = True;
        org::allbinary::game::layer::CollidableRTSBehavior.jclinit;
    }

    method initFields_CollidableUnitBehavior() {
        $!jf_layerPartialCellPositionsUtil = JR.c('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil').getInstance_0();
        $!jf_simpleSteeringVisitor = JR.c('org::allbinary::game::layer::unit::CollidableUnitBehavior_SimpleSteeringVisitor').new.jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0();
        self;
    }
    method jinit_CollidableUnitBehavior_1($collidable is copy) {
        self.jinit_CollidableRTSBehavior_1($collidable);
        self.initFields_CollidableUnitBehavior();
        self;
    }
    method collideNone_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        self.chase_2($ownerLayer, $collidableInterfaceCompositeInterface);
        my $rtsLayer = $collidableInterfaceCompositeInterface;
        if (($rtsLayer.getType_0() == JR.c('org::allbinary::game::layer::unit::UnitLayer').getStaticType_0())) {
            self.collideUnit_2($ownerLayer, $rtsLayer);
        }
    }
    method steer_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $ownerUnitLayer = $ownerLayer;
        my $unitLayer = $collidableInterfaceCompositeInterface;
        my $angleInfo2 = $unitLayer.getRotationAnimationInterface_0().getAngleInfoP_0();
        my $angleInfo = $ownerUnitLayer.getRotationAnimationInterface_0().getAngleInfoP_0();
        my $angle = JR.i32($angleInfo.getAngle_0() - $angleInfo2.getAngle_0());
        if ((($angle < 90) || ($angle > 270))) {
            return True;
        } elsif ((($angle >= 90) || ($angle <= 270))) {
            $ownerUnitLayer.getGameKeyEventList_0().add_1(JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0().getInstanceForKey_2($ownerUnitLayer, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT));
            return False;
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Error'));
    }
    method chase_2($ownerLayer is copy, $collidableInterfaceCompositeInterface is copy) {
        my $rtsLayer = $collidableInterfaceCompositeInterface;
        if (($rtsLayer.getType_0() == JR.c('org::allbinary::game::layer::unit::UnitLayer').getStaticType_0())) {
            if ((!$!jf_simpleSteeringVisitor.getList_0().contains_1($collidableInterfaceCompositeInterface))) {
                $!jf_simpleSteeringVisitor.getList_0().add_1($collidableInterfaceCompositeInterface);
            }
            my $ownerUnitLayer = $ownerLayer;
            my $list = $ownerUnitLayer.getUnitWaypointBehavior_0().getSteeringVisitorList_0();
            if ((!$list.contains_1($!jf_simpleSteeringVisitor))) {
                $list.add_1($!jf_simpleSteeringVisitor);
            }
        }
    }
    method collideUnit_2($ownerLayer is copy, $unitLayer is copy) {
        my $ownerUnitLayer = $ownerLayer;
        my $partialPositionList = JR.c('org::allbinary::game::layer::unit::UnitLayer').getPartialpositionlist_0();
        my $geographicMapCompositeInterface = $ownerUnitLayer.jf_allBinaryGameLayerManagerP;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $basicGeographicMap = $geographicMapInterface;
        my $dropCellPositionHistory = JR.c('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory').getInstance_0();
        my $tiledLayerUtil = JR.c('org::allbinary::game::layer::TiledLayerUtil').getInstance_0();
        my $tiledLayer = $basicGeographicMap.getAllBinaryTiledLayer_0();
        if ((($ownerLayer.getXP_0() < $unitLayer.getXP_0()) && ($ownerLayer.getX2_0() > $unitLayer.getXP_0()))) {
            my $diff = JR.i32($ownerLayer.getWidth_0() + 1);
            $!jf_layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $ownerLayer, JR.i32(-$diff), 0, $partialPositionList);
            if ((!$dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                my $x = JR.i32($unitLayer.getXP_0() - $diff);
                my $y = $ownerLayer.getYP_0();
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $ownerLayer.getWidth_0());
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $ownerLayer.getHeight_0());
                $ownerLayer.setPosition_3($x, $y, $ownerLayer.getZP_0());
            }
            $!jf_layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $unitLayer, $diff, 0, $partialPositionList);
            if ((!$dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                my $x = JR.i32($unitLayer.getXP_0() + $diff);
                my $y = $unitLayer.getYP_0();
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $unitLayer.getWidth_0());
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $unitLayer.getHeight_0());
                $unitLayer.setPosition_3($x, $y, $unitLayer.getZP_0());
            }
        }
        if ((($ownerLayer.getYP_0() < $unitLayer.getYP_0()) && ($ownerLayer.getY2_0() > $unitLayer.getYP_0()))) {
            my $diff = JR.i32($ownerLayer.getHeight_0() + 1);
            $!jf_layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $ownerLayer, 0, JR.i32(-$diff), $partialPositionList);
            if ((!$dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                my $x = $ownerLayer.getXP_0();
                my $y = JR.i32($unitLayer.getYP_0() - $diff);
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $ownerLayer.getWidth_0());
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $ownerLayer.getHeight_0());
                $ownerLayer.setPosition_3($x, $y, $ownerLayer.getZP_0());
            }
            $!jf_layerPartialCellPositionsUtil.getAllDXY_5($basicGeographicMap, $unitLayer, 0, $diff, $partialPositionList);
            if ((!$dropCellPositionHistory.anyCellPositionWithDrop_1($partialPositionList))) {
                my $x = $unitLayer.getXP_0();
                my $y = JR.i32($unitLayer.getYP_0() + $diff);
                $x = $tiledLayerUtil.keepOnMapX_3($tiledLayer, $x, $unitLayer.getWidth_0());
                $y = $tiledLayerUtil.keepOnMapY_3($tiledLayer, $y, $unitLayer.getHeight_0());
                $unitLayer.setPosition_3($x, $y, $unitLayer.getZP_0());
            }
        }
    }
}

class org::allbinary::game::layer::unit::CollidableUnitBehavior_SimpleSteeringVisitor is org::allbinary::game::layer::SteeringVisitor {

    submethod TWEAK() { $jci_CollidableUnitBehavior_SimpleSteeringVisitor or org::allbinary::game::layer::unit::CollidableUnitBehavior_SimpleSteeringVisitor.jclinit; }

    method jclinit() {
        return if $jci_CollidableUnitBehavior_SimpleSteeringVisitor;
        $jci_CollidableUnitBehavior_SimpleSteeringVisitor = True;
        org::allbinary::game::layer::SteeringVisitor.jclinit;
    }

    method initFields_CollidableUnitBehavior_SimpleSteeringVisitor() {
        self;
    }

    method jinit_CollidableUnitBehavior_SimpleSteeringVisitor_0() {
        self.jinit_SteeringVisitor_0();
        self.initFields_CollidableUnitBehavior_SimpleSteeringVisitor();
        self;
    }
        method visit_1($anyType is copy) {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                my $ownerLayer = $anyType;
                if ((self.getList_0().size_0() > 0)) {
                    my $allbinaryLayer = self.getList_0().get_1(0);
                    my $clear = self.jouter.steer_2($ownerLayer, $allbinaryLayer);
                    if ($clear) {
                        self.getList_0().clear_0();
                        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                    }
                    return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
                }
                return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                CATCH { default {
                    my $jcaughtN86934 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN86934, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN86934;
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'visit', $e);
                return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
                    } else {
                        JR.throw($jcaughtN86934);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::game::layer::unit::CollidableUnitBehavior', org::allbinary::game::layer::unit::CollidableUnitBehavior);
JR.register('org::allbinary::game::layer::unit::CollidableUnitBehavior_SimpleSteeringVisitor', org::allbinary::game::layer::unit::CollidableUnitBehavior_SimpleSteeringVisitor);

