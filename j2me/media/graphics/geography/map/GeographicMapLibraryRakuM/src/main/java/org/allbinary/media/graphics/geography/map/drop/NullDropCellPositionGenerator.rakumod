# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator;
my $jci_NullDropCellPositionGenerator;
my $jsf_NullDropCellPositionGenerator__instance = Any;

class org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator is org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator {

    submethod TWEAK() { $jci_NullDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_NullDropCellPositionGenerator;
        $jci_NullDropCellPositionGenerator = True;
        org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator.jclinit;
        $jsf_NullDropCellPositionGenerator__instance = JR.c('org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator').new.jinit_NullDropCellPositionGenerator_0();
    }
    method jsget_instance() is rw { $jci_NullDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator.jclinit; $jsf_NullDropCellPositionGenerator__instance }

    method initFields_NullDropCellPositionGenerator() {
        self;
    }

    method jinit_NullDropCellPositionGenerator_0() {
        self.jinit_BaseDropCellPositionGenerator_0();
        self.initFields_NullDropCellPositionGenerator();
        self;
    }
    method getInstance_0() {
        $jci_NullDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator.jclinit;
        return $jsf_NullDropCellPositionGenerator__instance;
    }
}


JR.register('org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::drop::NullDropCellPositionGenerator);

