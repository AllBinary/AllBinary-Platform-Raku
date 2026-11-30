# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior;
my $jci_GeographicMapTopViewGameLayerBehavior1;

class org::allbinary::game::behavior::topview::GeographicMapTopViewGameLayerBehavior1 is org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior {
    has $.jf_logUtil is rw = Any;
    has $.jf_gravityUtil is rw = Any;
    has $.jf_geographicMapBehavior is rw = Any;
    has $.jf_autoStepBlocks is rw = False;
    has $.jf_offsetY is rw = 0;
    has $.jf_previousGeographicMapCellPosition is rw = Any;

    submethod TWEAK() { $jci_GeographicMapTopViewGameLayerBehavior1 or org::allbinary::game::behavior::topview::GeographicMapTopViewGameLayerBehavior1.jclinit; }

    method jclinit() {
        return if $jci_GeographicMapTopViewGameLayerBehavior1;
        $jci_GeographicMapTopViewGameLayerBehavior1 = True;
        org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior.jclinit;
    }

    method initFields_GeographicMapTopViewGameLayerBehavior1() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gravityUtil = JR.c('org::allbinary::game::physics::acceleration::GravityUtil').getInstance_0();
        $!jf_geographicMapBehavior = JR.c('org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior').new.jinit_MultiGeographicMapBehavior_0();
        $!jf_previousGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        self;
    }
    method jinit_GeographicMapTopViewGameLayerBehavior1_3($maxGravityActionIndex is copy, $autoStepBlocks is copy, $offsetY is copy) {
        self.jinit_GeographicMapTopViewLayerBehavior_1($maxGravityActionIndex);
        self.initFields_GeographicMapTopViewGameLayerBehavior1();
        $!jf_autoStepBlocks = $autoStepBlocks;
        $!jf_offsetY = $offsetY;
        self;
    }
    method gravity_4($velocityProperties is copy, $geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy) {
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            $!jf_geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition);
            my $hasSolidBlock = self.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ((!$hasSolidBlock)) {
                $!jf_gravityUtil.process_2($velocityProperties, $!jf_gravityUtil.jf_GAME_GRAVITY_VELOCITY);
                $velocityProperties.limitXYToForwardAndReverseMaxVelocity_0();
                self.gravity_0();
            } else {
            }
        }
    }
    method getPosition_4($geographicMapInterfaceArray is copy, $layer is copy, $x is copy, $y is copy) {
        my $xCellPosition = JR.i32(JR.i32($layer.getXP_0() + JR.i32(-$x)) + $layer.getWidth_0());
        my $yCellPosition = JR.i32(JR.i32($layer.getYP_0() + JR.i32(-$y)) + $layer.getHeight_0());
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    method getLeftPosition_2($geographicMapInterfaceArray is copy, $layer is copy) {
        my $xCellPosition = $layer.getXP_0();
        my $yCellPosition = JR.i32($layer.getYP_0() + $layer.getHeight_0());
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    method getRightPosition_2($geographicMapInterfaceArray is copy, $layer is copy) {
        my $xCellPosition = JR.i32($layer.getXP_0() + $layer.getWidth_0());
        my $yCellPosition = JR.i32($layer.getYP_0() + $layer.getHeight_0());
        return $geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2($xCellPosition, $yCellPosition);
    }
    method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
        my $geographicMapCellPosition = self.getPosition_4($geographicMapInterfaceArray, $layer, $x, $y);
        if (((!JR.same($!jf_previousGeographicMapCellPosition, $geographicMapCellPosition)) && (!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) {
            my $possibleStepGeographicMapCellPosition = $geographicMapCellPosition;
            my $tiledLayer = $geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0();
            if ((((($possibleStepGeographicMapCellPosition.getColumn_0() > 0) && ($possibleStepGeographicMapCellPosition.getRow_0() > 0)) && ($possibleStepGeographicMapCellPosition.getColumn_0() < $tiledLayer.getColumns_0())) && ($possibleStepGeographicMapCellPosition.getRow_0() < $tiledLayer.getRows_0()))) {
                $!jf_geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
                my $hasSolidBlock = self.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
                if ($hasSolidBlock) {
                    $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                    $!jf_previousGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                } else {
                    $!jf_previousGeographicMapCellPosition = $possibleStepGeographicMapCellPosition;
                    return $possibleStepGeographicMapCellPosition;
                }
            }
        }
        $!jf_previousGeographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    method moveAndLand_7($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $geographicMapCellPosition is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            my $topViewCharacterInterface = ($layer);
            $topViewCharacterInterface.terrainMove_4($geographicMapInterfaceArray, $geographicMapCellTypeArray, $x, $y);
        } else {
        }
    }
    method move_6($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy, $x is copy, $y is copy) {
        my $geographicMapCellPosition = self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y);
        self.moveAndLand_7($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y);
        if ((JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            return False;
        } else {
            return True;
        }
    }
    method left_4($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy) {
        my $geographicMapCellPosition = self.getLeftPosition_2($geographicMapInterfaceArray, $layer);
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            my $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2($geographicMapCellPosition.getColumn_0(), JR.i32($geographicMapCellPosition.getRow_0() - 1));
            $!jf_geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            my $hasSolidBlock = self.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($!jf_autoStepBlocks) {
                    my $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface.leftp_0();
                } else {
                    $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                my $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface.leftp_0();
            }
        }
    }
    method right_4($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy, $velocityProperties is copy, $layer is copy) {
        my $geographicMapCellPosition = self.getRightPosition_2($geographicMapInterfaceArray, $layer);
        if ((!JR.same($geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            my $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2($geographicMapCellPosition.getColumn_0(), JR.i32($geographicMapCellPosition.getRow_0() - 1));
            $!jf_geographicMapBehavior.getCellTypeAt_3($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            my $hasSolidBlock = self.hasSolidBlock_2($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($!jf_autoStepBlocks) {
                    my $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface.rightp_0();
                } else {
                    $velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                my $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface.rightp_0();
            }
        }
    }
}


JR.register('org::allbinary::game::behavior::topview::GeographicMapTopViewGameLayerBehavior1', org::allbinary::game::behavior::topview::GeographicMapTopViewGameLayerBehavior1);

