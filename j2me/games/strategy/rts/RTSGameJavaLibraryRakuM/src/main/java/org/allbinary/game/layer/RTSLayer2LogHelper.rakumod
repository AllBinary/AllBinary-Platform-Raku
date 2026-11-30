# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSLayer2LogHelper;
my $jsf_RTSLayer2LogHelper__instance = Any;

class org::allbinary::game::layer::RTSLayer2LogHelper is java::lang::Object {

    submethod TWEAK() { $jci_RTSLayer2LogHelper or org::allbinary::game::layer::RTSLayer2LogHelper.jclinit; }

    method jclinit() {
        return if $jci_RTSLayer2LogHelper;
        $jci_RTSLayer2LogHelper = True;
        $jsf_RTSLayer2LogHelper__instance = JR.c('org::allbinary::game::layer::RTSLayer2LogHelper').new.jinit_RTSLayer2LogHelper_0();
    }
    method jsget_instance() is rw { $jci_RTSLayer2LogHelper or org::allbinary::game::layer::RTSLayer2LogHelper.jclinit; $jsf_RTSLayer2LogHelper__instance }

    method initFields_RTSLayer2LogHelper() {
        self;
    }

    method jinit_RTSLayer2LogHelper_0() {
        self.jinit_Object_0();
        self.initFields_RTSLayer2LogHelper();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayer2LogHelper or org::allbinary::game::layer::RTSLayer2LogHelper.jclinit;
        return $jsf_RTSLayer2LogHelper__instance;
    }
    method steeringUp_1($pathFindingLayerInterface is copy) {
    }
    method steeringFireOrStop_1($pathFindingLayerInterface is copy) {
    }
    method buildingAbove_1($pathFindingLayerInterface is copy) {
    }
    method buildingChaseLeft_2($pathFindingLayerInterface is copy, $angle is copy) {
    }
    method buildingChaseRight_2($pathFindingLayerInterface is copy, $angle is copy) {
    }
    method buildingDown_1($pathFindingLayerInterface is copy) {
    }
    method buildingChaseDown_2($pathFindingLayerInterface is copy, $angle is copy) {
    }
    method buildingChaseUp_2($pathFindingLayerInterface is copy, $angle is copy) {
    }
    method buildingLeft_0() {
    }
    method buildingRight_0() {
    }
}


JR.register('org::allbinary::game::layer::RTSLayer2LogHelper', org::allbinary::game::layer::RTSLayer2LogHelper);

