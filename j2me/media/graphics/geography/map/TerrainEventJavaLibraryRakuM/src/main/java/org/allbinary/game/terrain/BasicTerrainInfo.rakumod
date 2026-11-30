# Generated Code Do Not Modify
# package org.allbinary.game.terrain
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicTerrainInfo;
my $jsf_BasicTerrainInfo__NULL_BASIC_TERRAIN_INFO = Any;

class org::allbinary::game::terrain::BasicTerrainInfo is java::lang::Object {
    has $.jf_angle is rw = Any;

    submethod TWEAK() { $jci_BasicTerrainInfo or org::allbinary::game::terrain::BasicTerrainInfo.jclinit; }

    method jclinit() {
        return if $jci_BasicTerrainInfo;
        $jci_BasicTerrainInfo = True;
        $jsf_BasicTerrainInfo__NULL_BASIC_TERRAIN_INFO = JR.c('org::allbinary::game::terrain::BasicTerrainInfo').new.jinit_BasicTerrainInfo_1(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_NOT_ANGLE);
    }
    method jsget_NULL_BASIC_TERRAIN_INFO() is rw { $jci_BasicTerrainInfo or org::allbinary::game::terrain::BasicTerrainInfo.jclinit; $jsf_BasicTerrainInfo__NULL_BASIC_TERRAIN_INFO }

    method initFields_BasicTerrainInfo() {
        self;
    }
    method jinit_BasicTerrainInfo_1($angle is copy) {
        self.jinit_Object_0();
        self.initFields_BasicTerrainInfo();
        $!jf_angle = $angle;
        self;
    }
    method getAngle_0() {
        return $!jf_angle;
    }
    method setAngle_1($angle is copy) {
        $!jf_angle = $angle;
    }
}


JR.register('org::allbinary::game::terrain::BasicTerrainInfo', org::allbinary::game::terrain::BasicTerrainInfo);

