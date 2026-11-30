# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_PrimaryWaypointHelper;
my $jsf_PrimaryWaypointHelper__instance = Any;

class org::allbinary::game::input::form::PrimaryWaypointHelper is java::lang::Object {
    has $.jf_waypointLayer is rw = Any;

    submethod TWEAK() { $jci_PrimaryWaypointHelper or org::allbinary::game::input::form::PrimaryWaypointHelper.jclinit; }

    method jclinit() {
        return if $jci_PrimaryWaypointHelper;
        $jci_PrimaryWaypointHelper = True;
        $jsf_PrimaryWaypointHelper__instance = JR.c('org::allbinary::game::input::form::PrimaryWaypointHelper').new.jinit_PrimaryWaypointHelper_0();
    }
    method jsget_instance() is rw { $jci_PrimaryWaypointHelper or org::allbinary::game::input::form::PrimaryWaypointHelper.jclinit; $jsf_PrimaryWaypointHelper__instance }

    method initFields_PrimaryWaypointHelper() {
        $!jf_waypointLayer = JR.c('org::allbinary::game::layer::NullPathFindingLayer').jsget_NULL_PATH_FINDING_LAYER;
        self;
    }
    method getInstance_0() {
        $jci_PrimaryWaypointHelper or org::allbinary::game::input::form::PrimaryWaypointHelper.jclinit;
        return $jsf_PrimaryWaypointHelper__instance;
    }
    method jinit_PrimaryWaypointHelper_0() {
        self.jinit_Object_0();
        self.initFields_PrimaryWaypointHelper();
        self;
    }
    method getWaypointLayer_0() {
        return $!jf_waypointLayer;
    }
    method setWaypointLayer_1($waypointLayer is copy) {
        $!jf_waypointLayer = $waypointLayer;
    }
}


JR.register('org::allbinary::game::input::form::PrimaryWaypointHelper', org::allbinary::game::input::form::PrimaryWaypointHelper);

