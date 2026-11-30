# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::RTSLayer2LogHelper;
my $jci_RTSLayer2SelectedLogHelper;
my $jsf_RTSLayer2SelectedLogHelper__instanceC = Any;

class org::allbinary::game::layer::RTSLayer2SelectedLogHelper is org::allbinary::game::layer::RTSLayer2LogHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_TRACK_TO_FIRE_OR_MOVE is rw = Any;
    has $.jf_BUILDING_CHASE is rw = Any;

    submethod TWEAK() { $jci_RTSLayer2SelectedLogHelper or org::allbinary::game::layer::RTSLayer2SelectedLogHelper.jclinit; }

    method jclinit() {
        return if $jci_RTSLayer2SelectedLogHelper;
        $jci_RTSLayer2SelectedLogHelper = True;
        org::allbinary::game::layer::RTSLayer2LogHelper.jclinit;
        $jsf_RTSLayer2SelectedLogHelper__instanceC = JR.c('org::allbinary::game::layer::RTSLayer2SelectedLogHelper').new.jinit_RTSLayer2SelectedLogHelper_0();
    }
    method jsget_instanceC() is rw { $jci_RTSLayer2SelectedLogHelper or org::allbinary::game::layer::RTSLayer2SelectedLogHelper.jclinit; $jsf_RTSLayer2SelectedLogHelper__instanceC }

    method initFields_RTSLayer2SelectedLogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_TRACK_TO_FIRE_OR_MOVE = 'trackTo:fireOrMove';
        $!jf_BUILDING_CHASE = 'buildingChase';
        self;
    }

    method jinit_RTSLayer2SelectedLogHelper_0() {
        self.jinit_RTSLayer2LogHelper_0();
        self.initFields_RTSLayer2SelectedLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayer2SelectedLogHelper or org::allbinary::game::layer::RTSLayer2SelectedLogHelper.jclinit;
        return $jsf_RTSLayer2SelectedLogHelper__instanceC;
    }
    method steeringUp_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Up').toString_0(), self, $!jf_TRACK_TO_FIRE_OR_MOVE);
    }
    method steeringFireOrStop_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Fire/All Stop').toString_0(), self, $!jf_TRACK_TO_FIRE_OR_MOVE);
    }
    method buildingAbove_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Above').toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingChaseLeft_2($pathFindingLayerInterface is copy, $angle is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Left: ').appendint_1($angle).toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingChaseRight_2($pathFindingLayerInterface is copy, $angle is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Right: ').appendint_1($angle).toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingDown_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Below').toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingChaseDown_2($pathFindingLayerInterface is copy, $angle is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Down: ').appendint_1($angle).toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingChaseUp_2($pathFindingLayerInterface is copy, $angle is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' steering - Going Up: ').appendint_1($angle).toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingLeft_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Left').toString_0(), self, $!jf_BUILDING_CHASE);
    }
    method buildingRight_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1(' Building Right').toString_0(), self, $!jf_BUILDING_CHASE);
    }
}


JR.register('org::allbinary::game::layer::RTSLayer2SelectedLogHelper', org::allbinary::game::layer::RTSLayer2SelectedLogHelper);

