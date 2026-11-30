# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::map::drop::DropCellPositionGeneratorInterface;
my $jci_BaseDropCellPositionGenerator;

class org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator is java::lang::Object does org::allbinary::media::graphics::geography::map::drop::DropCellPositionGeneratorInterface {

    submethod TWEAK() { $jci_BaseDropCellPositionGenerator or org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator.jclinit; }

    method jclinit() {
        return if $jci_BaseDropCellPositionGenerator;
        $jci_BaseDropCellPositionGenerator = True;
    }

    method initFields_BaseDropCellPositionGenerator() {
        self;
    }

    method jinit_BaseDropCellPositionGenerator_0() {
        self.jinit_Object_0();
        self.initFields_BaseDropCellPositionGenerator();
        self;
    }
    method getName_0() {
        return JR.getClass(self).getName_0();
    }
    method update_2($allBinaryGameLayerManager is copy, $geographicMapInterface is copy) {
    }
    method isDropAllowedAt_1($geographicMapCellPosition is copy) {
        return True;
    }
    method processTick_1($allBinaryLayerManager is copy) {
    }
}


JR.register('org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator', org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator);

