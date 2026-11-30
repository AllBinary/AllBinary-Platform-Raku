# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper;
my $jci_WaypointRunnableSelectedLogHelper;
my $jsf_WaypointRunnableSelectedLogHelper__instanceC = Any;

class org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper is org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_WaypointRunnableSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper.jclinit; }

    method jclinit() {
        return if $jci_WaypointRunnableSelectedLogHelper;
        $jci_WaypointRunnableSelectedLogHelper = True;
        org::allbinary::game::layer::waypoint::WaypointRunnableLogHelper.jclinit;
        $jsf_WaypointRunnableSelectedLogHelper__instanceC = JR.c('org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper').new.jinit_WaypointRunnableSelectedLogHelper_0();
    }
    method jsget_instanceC() is rw { $jci_WaypointRunnableSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper.jclinit; $jsf_WaypointRunnableSelectedLogHelper__instanceC }

    method initFields_WaypointRunnableSelectedLogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_WaypointRunnableSelectedLogHelper_0() {
        self.jinit_WaypointRunnableLogHelper_0();
        self.initFields_WaypointRunnableSelectedLogHelper();
        self;
    }
    method getInstance_0() {
        $jci_WaypointRunnableSelectedLogHelper or org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper.jclinit;
        return $jsf_WaypointRunnableSelectedLogHelper__instanceC;
    }
    method start_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1($!jf_commonStrings.jf_START_RUNNABLE).toString_0(), self, $!jf_commonStrings.jf_RUN);
    }
    method end_1($pathFindingLayerInterface is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($pathFindingLayerInterface.getName_0()).append_1($!jf_commonStrings.jf_END_RUNNABLE).toString_0(), self, $!jf_commonStrings.jf_RUN);
    }
}


JR.register('org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper', org::allbinary::game::layer::waypoint::WaypointRunnableSelectedLogHelper);

