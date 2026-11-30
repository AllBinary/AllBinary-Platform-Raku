# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface;
my $jci_BasePathFindingInfoFactory;
my $jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor;

class org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasePathFindingInfoFactory or org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_BasePathFindingInfoFactory;
        $jci_BasePathFindingInfoFactory = True;
    }

    method initFields_BasePathFindingInfoFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BasePathFindingInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasePathFindingInfoFactory();
        self;
    }
    method init_3($geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy) {
        
        $geographicMapInterface.getGeographicMapCellPositionFactory_0().visit_1(JR.c('org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor').new.jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(self, $geographicMapInterface, $pathFindingInfo, $mapArray));
    }
    method addStartPathFindingNode_2($pathFindingInfo is copy, $startGeographicMapCellPosition is copy) {
        $pathFindingInfo.addStartPathFindingNode_1(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNode').new.jinit_PathFindingNode_2(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, $startGeographicMapCellPosition));
    }
    method addEndPathFindingNode_2($pathFindingInfo is copy, $endGeographicMapCellPosition is copy) {
        $pathFindingInfo.addEndPathFindingNode_1(JR.c('org::allbinary::media::graphics::geography::pathfinding::PathFindingNode').new.jinit_PathFindingNode_2(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, $endGeographicMapCellPosition));
    }
    method getInstancePathFindingInfo_2($geographicMapInterface is copy, $graphArray is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}

class org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor is java::lang::Object does org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInitVisitorInterface {
    has $.jf_startLineId is rw = 0;
    has $.jf_finishLineId is rw = 0;
    has $.jf_pathFindingInfoFactory is rw = Any;
    has $.jf_geographicMapInterface is rw = Any;
    has $.jf_pathFindingInfo is rw = Any;
    has $.jf_mapArray is rw = Any;

    submethod TWEAK() { $jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor or org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclinit; }

    method jclinit() {
        return if $jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor;
        $jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = True;
    }

    method initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor() {
        self;
    }
            method jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4($pathFindingInfoFactory is copy, $geographicMapInterface is copy, $pathFindingInfo is copy, $mapArray is copy) {
                self.jinit_Object_0();
                self.initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor();
                $!jf_pathFindingInfoFactory = $pathFindingInfoFactory;
                $!jf_geographicMapInterface = $geographicMapInterface;
                $!jf_pathFindingInfo = $pathFindingInfo;
                $!jf_mapArray = $mapArray;
                my $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface.getGeographicMapCellTypeFactory_0();
                $!jf_startLineId = $raceTrackGeographicMapCellTypeFactory.getStartType_0();
                $!jf_finishLineId = $raceTrackGeographicMapCellTypeFactory.getEndType_0();
                self;
            }
            method visit_2($tiledLayer is copy, $cellPosition is copy) {
                my $row = $cellPosition.getRow_0();
                my $column = $cellPosition.getColumn_0();
                {
                    my $cellTypeId = $!jf_mapArray[$row][$column];
                    my $geographicCellType = $!jf_geographicMapInterface.getCellTypeFromMapCellTypeInt_1($cellTypeId);
                    if (($geographicCellType == $!jf_startLineId)) {
                        $!jf_pathFindingInfoFactory.addStartPathFindingNode_2($!jf_pathFindingInfo, $cellPosition);
                    }
                    if (($geographicCellType == $!jf_finishLineId)) {
                        if (($geographicCellType == $!jf_startLineId)) {
                            $!jf_pathFindingInfoFactory.addEndPathFindingNode_2($!jf_pathFindingInfo, $!jf_geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0().getInstance_7($!jf_geographicMapInterface, $cellPosition.getColumn_0(), $cellPosition.getRow_0(), $tiledLayer.getColumns_0(), $tiledLayer.getRows_0(), $tiledLayer.getCellWidth_0(), $tiledLayer.getCellHeight_0()));
                        } else {
                            $!jf_pathFindingInfoFactory.addEndPathFindingNode_2($!jf_pathFindingInfo, $cellPosition);
                        }
                    }
                    my $raceTrackGeographicMapCellTypeFactory = $!jf_geographicMapInterface.getGeographicMapCellTypeFactory_0();
                    my $geographicMapCellTypeFactory = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory').getInstance_0();
                    if ($raceTrackGeographicMapCellTypeFactory.isPath_1($geographicMapCellTypeFactory.get_1($geographicCellType))) {
                        JR.c('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory').getInstance_0().track_1($cellPosition);
                    } else {
                    }
                    CATCH { default {
                        my $jcaughtN71384 = JR.caught($_);
                        if (JR.instanceOf($jcaughtN71384, JR.c('java::lang::Exception'))) {
                            my $e = $jcaughtN71384;
                    my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
                    $!jf_pathFindingInfoFactory.jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonSeps.jf_BRACKET_OPEN).appendint_1($row).append_1($commonSeps.jf_BRACKET_CLOSE).append_1($commonSeps.jf_BRACKET_OPEN).appendint_1($column).append_1('] in [').appendint_1($!jf_mapArray.elems).append_1($commonSeps.jf_BRACKET_CLOSE).append_1($commonSeps.jf_BRACKET_OPEN).appendint_1($!jf_mapArray[0].elems).append_1($commonSeps.jf_BRACKET_CLOSE).toString_0(), self, 'visit', $e);
                    JR.throw($e);
                        } else {
                            JR.throw($jcaughtN71384);
                        }
                    } }
                }
            }
}


JR.register('org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory', org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory);
JR.register('org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor', org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor);

