# Generated Code Do Not Modify
# package org.allbinary.game.ai.path
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicAIProcessor;

class org::allbinary::game::ai::path::BasicAIProcessor is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_geographicMapCellHistory is rw = Any;
    has $.jf_geographicMapCellPositionBasicArrayList is rw = Any;
    has $.jf_geographicMapCellPathHistoryInfo is rw = Any;
    has $.jf_basicAI is rw = Any;
    has $.jf_geographicMapDirectionUtil is rw = Any;

    submethod TWEAK() { $jci_BasicAIProcessor or org::allbinary::game::ai::path::BasicAIProcessor.jclinit; }

    method jclinit() {
        return if $jci_BasicAIProcessor;
        $jci_BasicAIProcessor = True;
    }

    method initFields_BasicAIProcessor() {
        $!jf_geographicMapDirectionUtil = JR.c('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil').getInstance_0();
        self;
    }
    method jinit_BasicAIProcessor_6($name is copy, $geographicMapCellHistory is copy, $geographicMapCellPathHistoryInfo is copy, $chosenPathList is copy, $angleInfo is copy, $seed is copy) {
        self.jinit_Object_0();
        self.initFields_BasicAIProcessor();
        $!jf_name = $name;
        $!jf_geographicMapCellHistory = $geographicMapCellHistory;
        $!jf_geographicMapCellPositionBasicArrayList = $chosenPathList;
        $!jf_geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo;
        self.setName_1($name);
        self.setNewPath_2($geographicMapCellHistory, $chosenPathList);
        $!jf_basicAI = JR.c('org::allbinary::game::ai::path::BasicDirectionAIHelper').new.jinit_BasicDirectionAIHelper_2(self.getName_0(), $angleInfo);
        self;
    }
    method setNewPath_2($geographicMapCellHistory is copy, $chosenPathList is copy) {
        self.setGeographicMapCellHistory_1($geographicMapCellHistory);
        $!jf_geographicMapCellPositionBasicArrayList = $chosenPathList;
        self.init_0();
    }
    method init_0() {
        $!jf_geographicMapCellPathHistoryInfo = JR.c('org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo').new.jinit_GeographicMapCellPathHistoryInfo_0();
        $!jf_geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1($!jf_geographicMapCellPositionBasicArrayList.get_1(JR.i32($!jf_geographicMapCellPositionBasicArrayList.size_0() - 1)));
        $!jf_geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition_1($!jf_geographicMapCellPositionBasicArrayList.get_1(JR.i32($!jf_geographicMapCellPositionBasicArrayList.size_0() - 1)));
        self.update_0();
    }
    method goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition is copy) {
        my $keyDirection = JR.i32(-1);
        my $goToGeographicMapCellPosition = $!jf_geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition_0();
        my $geographicMapDirectionData = $!jf_geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        if ((JR.same($geographicMapDirectionData, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NOT_BORDERED_WITH))) {
            $geographicMapDirectionData = $!jf_geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        }
        $keyDirection = $!jf_basicAI.getAIKeyPressedFromDirection_1($geographicMapDirectionData);
        return $keyDirection;
    }
    method update_0() {
        $!jf_geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition_1(self.getGeographicMapCellHistory_0().getFirstUnvisited_0());
        $!jf_geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition_1($!jf_geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition_0());
    }
    method processAI_2($myManager is copy, $currentGeographicMapCellPosition is copy) {
        my $keyDirection = JR.i32(-1);
        if ($!jf_geographicMapCellPositionBasicArrayList.contains_1($currentGeographicMapCellPosition)) {
            self.update_0();
            $keyDirection = self.goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition);
            $!jf_geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition_1($currentGeographicMapCellPosition);
        } else {
            $keyDirection = self.goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition);
        }
        return $keyDirection;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getGeographicMapCellPathHistoryInfo_0() {
        return $!jf_geographicMapCellPathHistoryInfo;
    }
    method setGeographicMapCellPathHistoryInfo_1($geographicMapCellPathHistoryInfo is copy) {
        $!jf_geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo;
    }
    method getGeographicMapCellHistory_0() {
        return $!jf_geographicMapCellHistory;
    }
    method setGeographicMapCellHistory_1($geographicMapCellHistory is copy) {
        $!jf_geographicMapCellHistory = $geographicMapCellHistory;
    }
}


JR.register('org::allbinary::game::ai::path::BasicAIProcessor', org::allbinary::game::ai::path::BasicAIProcessor);

