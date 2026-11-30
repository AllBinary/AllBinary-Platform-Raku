# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSLayerLogHelper;
my $jci_RTSLayerSelectedLogHelper;
my $jsf_RTSLayerSelectedLogHelper__instanceC = Any;

class org::allbinary::game::layer::RTSLayerSelectedLogHelper is org::allbinary::game::layer::RTSLayerLogHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_positionStrings is rw = Any;
    has $.jf_TRACKTO_TURNTO is rw = Any;

    submethod TWEAK() { $jci_RTSLayerSelectedLogHelper or org::allbinary::game::layer::RTSLayerSelectedLogHelper.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerSelectedLogHelper;
        $jci_RTSLayerSelectedLogHelper = True;
        org::allbinary::game::layer::RTSLayerLogHelper.jclinit;
        $jsf_RTSLayerSelectedLogHelper__instanceC = JR.c('org::allbinary::game::layer::RTSLayerSelectedLogHelper').new.jinit_RTSLayerSelectedLogHelper_0();
    }
    method jsget_instanceC() is rw { $jci_RTSLayerSelectedLogHelper or org::allbinary::game::layer::RTSLayerSelectedLogHelper.jclinit; $jsf_RTSLayerSelectedLogHelper__instanceC }

    method initFields_RTSLayerSelectedLogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        $!jf_TRACKTO_TURNTO = 'trackTo:turnTo';
        self;
    }

    method jinit_RTSLayerSelectedLogHelper_0() {
        self.jinit_RTSLayerLogHelper_0();
        self.initFields_RTSLayerSelectedLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayerSelectedLogHelper or org::allbinary::game::layer::RTSLayerSelectedLogHelper.jclinit;
        return $jsf_RTSLayerSelectedLogHelper__instanceC;
    }
    method setClosestGeographicMapCellHistory_2($associatedAdvancedRTSGameLayer is copy, $pathsList is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START);
        $stringBuffer.appendint_1($pathsList.size_0());
        $stringBuffer.append_1(' -> ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($pathsList));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: setClosestGeographicMapCellHistory');
    }
    method trackTo_5($associatedAdvancedRTSGameLayer is copy, $nextUnvisitedPathGeographicMapCellPosition is copy, $dx is copy, $dy is copy, $reason is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($nextUnvisitedPathGeographicMapCellPosition));
        $stringBuffer.append_1($!jf_positionStrings.jf_DX_LABEL);
        $stringBuffer.appendint_1($dx);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_positionStrings.jf_DY_LABEL);
        $stringBuffer.appendint_1($dy);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($reason);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'selected: trackTo');
    }
    method turnTo_8($associatedAdvancedRTSGameLayer is copy, $dx is copy, $dy is copy, $angleInfo is copy, $angle is copy, $movementAngle is copy, $evading is copy, $targetAngle is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($associatedAdvancedRTSGameLayer.getName_0());
        $stringBuffer.append_1(' steering - ');
        $stringBuffer.append_1($!jf_positionStrings.jf_DX_LABEL);
        $stringBuffer.appendint_1($dx);
        $stringBuffer.append_1($!jf_commonSeps.jf_SPACE);
        $stringBuffer.append_1($!jf_positionStrings.jf_DY_LABEL);
        $stringBuffer.appendint_1($dy);
        $stringBuffer.append_1(' angle: ');
        $stringBuffer.appendint_1($angle);
        $stringBuffer.append_1(' movementAngle: ');
        $stringBuffer.append_1($movementAngle.jf_name);
        $stringBuffer.append_1($!jf_commonSeps.jf_FORWARD_SLASH);
        $stringBuffer.appendshort_1($movementAngle.getValue_0());
        if ((($angleInfo).defined)) {
            my $angleIncrement = $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0();
            $stringBuffer.append_1(' angleIncrement: ');
            $stringBuffer.appendshort_1($angleIncrement);
        }
        $stringBuffer.append_1(' Evading: ');
        $stringBuffer.appendboolean_1($evading);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method doneMoving_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - done moving 0,0').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method closeEnough_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - close enough').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method movingLeft_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingLeft').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method movingRight_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingRight').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method movingUp_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingUp').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method movingDown_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - allow movingDown').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method currentMoveEnded_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - correct angle, but movement not needed for current deltas so reseting movement angle').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method evade_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - evade').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method rotateLeft_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - rotating left').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method rotateRight_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - rotating right').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method handle_2($associatedAdvancedRTSGameLayer is copy, $movementAngle is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - movementAngle: ').append_1($movementAngle.jf_name).append_1($!jf_commonSeps.jf_FORWARD_SLASH).appendshort_1($movementAngle.getValue_0()).toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method noRotation_1($associatedAdvancedRTSGameLayer is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(' steering - Do not rotate').toString_0(), self, $!jf_TRACKTO_TURNTO);
    }
    method notOnPath_4($associatedAdvancedRTSGameLayer is copy, $geographicMapCellHistory is copy, $currentGeographicMapCellPosition is copy, $pathList is copy) {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($associatedAdvancedRTSGameLayer.getName_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).appendint_1($geographicMapCellHistory.getTotalVisited_0()).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($stringUtil.toString_1($currentGeographicMapCellPosition)).append_1(' - trying to move but not on path: ').append_1($stringUtil.toString_1($pathList)).toString_0(), self, 'turnTo');
    }
}


JR.register('org::allbinary::game::layer::RTSLayerSelectedLogHelper', org::allbinary::game::layer::RTSLayerSelectedLogHelper);

