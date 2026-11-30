# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.pickup.points
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointsResources;
my $jsf_PointsResources__SINGLETON = Any;

class org::allbinary::game::ag::layer::pickup::points::PointsResources is java::lang::Object {
    has $.jf_RESOURCE is rw = Any;
    has $.jf_RESOURCE_2 is rw = Any;
    has $.jf_RESOURCE_3 is rw = Any;
    has $.jf_RESOURCE_4 is rw = Any;

    submethod TWEAK() { $jci_PointsResources or org::allbinary::game::ag::layer::pickup::points::PointsResources.jclinit; }

    method jclinit() {
        return if $jci_PointsResources;
        $jci_PointsResources = True;
        $jsf_PointsResources__SINGLETON = JR.c('org::allbinary::game::ag::layer::pickup::points::PointsResources').new.jinit_PointsResources_0();
    }
    method jsget_SINGLETON() is rw { $jci_PointsResources or org::allbinary::game::ag::layer::pickup::points::PointsResources.jclinit; $jsf_PointsResources__SINGLETON }

    method initFields_PointsResources() {
        $!jf_RESOURCE = 'points_drop_20_by_20.png';
        $!jf_RESOURCE_2 = 'points_2_drop_20_by_20.png';
        $!jf_RESOURCE_3 = 'points_3_drop_20_by_20.png';
        $!jf_RESOURCE_4 = 'points_4_drop_20_by_20.png';
        self;
    }
    method jinit_PointsResources_0() {
        self.jinit_Object_0();
        self.initFields_PointsResources();
        self;
    }
    method getInstance_0() {
        $jci_PointsResources or org::allbinary::game::ag::layer::pickup::points::PointsResources.jclinit;
        return $jsf_PointsResources__SINGLETON;
    }
}


JR.register('org::allbinary::game::ag::layer::pickup::points::PointsResources', org::allbinary::game::ag::layer::pickup::points::PointsResources);

