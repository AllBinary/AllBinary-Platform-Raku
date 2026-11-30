# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTopViewGeographicMapStrings;
my $jsf_BasicTopViewGeographicMapStrings__instance = Any;

class org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings is java::lang::Object {
    has $.jf_DEFAULT is rw = Any;
    has $.jf_OTHER is rw = Any;
    has $.jf_WALL is rw = Any;
    has $.jf_OFF_MAP is rw = Any;
    has $.jf_FLOOR is rw = Any;
    has $.jf_DOOR is rw = Any;
    has $.jf_STAIRS_UP is rw = Any;
    has $.jf_STAIRS_DOWN is rw = Any;

    submethod TWEAK() { $jci_BasicTopViewGeographicMapStrings or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings.jclinit; }

    method jclinit() {
        return if $jci_BasicTopViewGeographicMapStrings;
        $jci_BasicTopViewGeographicMapStrings = True;
        $jsf_BasicTopViewGeographicMapStrings__instance = JR.c('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings').new.jinit_BasicTopViewGeographicMapStrings_0();
    }
    method jsget_instance() is rw { $jci_BasicTopViewGeographicMapStrings or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings.jclinit; $jsf_BasicTopViewGeographicMapStrings__instance }

    method initFields_BasicTopViewGeographicMapStrings() {
        $!jf_DEFAULT = 'Default';
        $!jf_OTHER = 'Other';
        $!jf_WALL = 'Wall';
        $!jf_OFF_MAP = 'OffMap';
        $!jf_FLOOR = 'Floor';
        $!jf_DOOR = 'Door';
        $!jf_STAIRS_UP = 'StairsUp';
        $!jf_STAIRS_DOWN = 'StairsDown';
        self;
    }

    method jinit_BasicTopViewGeographicMapStrings_0() {
        self.jinit_Object_0();
        self.initFields_BasicTopViewGeographicMapStrings();
        self;
    }
    method getInstance_0() {
        $jci_BasicTopViewGeographicMapStrings or org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings.jclinit;
        return $jsf_BasicTopViewGeographicMapStrings__instance;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings', org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings);

