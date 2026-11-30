# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvancedRTSLayerUtil;
my $jsf_AdvancedRTSLayerUtil__instance = Any;

class org::allbinary::game::layer::AdvancedRTSLayerUtil is java::lang::Object {

    submethod TWEAK() { $jci_AdvancedRTSLayerUtil or org::allbinary::game::layer::AdvancedRTSLayerUtil.jclinit; }

    method jclinit() {
        return if $jci_AdvancedRTSLayerUtil;
        $jci_AdvancedRTSLayerUtil = True;
        $jsf_AdvancedRTSLayerUtil__instance = JR.c('org::allbinary::game::layer::AdvancedRTSLayerUtil').new.jinit_AdvancedRTSLayerUtil_0();
    }
    method jsget_instance() is rw { $jci_AdvancedRTSLayerUtil or org::allbinary::game::layer::AdvancedRTSLayerUtil.jclinit; $jsf_AdvancedRTSLayerUtil__instance }

    method initFields_AdvancedRTSLayerUtil() {
        self;
    }

    method jinit_AdvancedRTSLayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_AdvancedRTSLayerUtil();
        self;
    }
    method getInstance_0() {
        $jci_AdvancedRTSLayerUtil or org::allbinary::game::layer::AdvancedRTSLayerUtil.jclinit;
        return $jsf_AdvancedRTSLayerUtil__instance;
    }
    method createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap is copy) {
        my $hashtable = JR.c('org::allbinary::game::layer::RTSLayerUtil').getInstance_0().createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap);
        $hashtable.put_2(JR.c('org::allbinary::game::layer::waypoint::WorkWaypoint').jsget_ID, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(50));
        return $hashtable;
    }
}


JR.register('org::allbinary::game::layer::AdvancedRTSLayerUtil', org::allbinary::game::layer::AdvancedRTSLayerUtil);

