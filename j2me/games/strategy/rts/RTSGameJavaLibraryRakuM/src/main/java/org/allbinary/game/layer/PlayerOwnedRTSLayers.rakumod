# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlayerOwnedRTSLayers;

class org::allbinary::game::layer::PlayerOwnedRTSLayers is java::lang::Object {
    has $.jf_rtsLayerList is rw = Any;

    submethod TWEAK() { $jci_PlayerOwnedRTSLayers or org::allbinary::game::layer::PlayerOwnedRTSLayers.jclinit; }

    method jclinit() {
        return if $jci_PlayerOwnedRTSLayers;
        $jci_PlayerOwnedRTSLayers = True;
    }

    method initFields_PlayerOwnedRTSLayers() {
        $!jf_rtsLayerList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_PlayerOwnedRTSLayers_0() {
        self.jinit_Object_0();
        self.initFields_PlayerOwnedRTSLayers();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('All: ');
        $stringBuffer.appendint_1($!jf_rtsLayerList.size_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::PlayerOwnedRTSLayers', org::allbinary::game::layer::PlayerOwnedRTSLayers);

