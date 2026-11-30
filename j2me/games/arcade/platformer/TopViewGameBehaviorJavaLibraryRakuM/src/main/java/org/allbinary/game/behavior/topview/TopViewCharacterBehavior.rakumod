# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
use v6.d;
need JR;
need java::lang::Object;
my $jci_TopViewCharacterBehavior;

class org::allbinary::game::behavior::topview::TopViewCharacterBehavior is java::lang::Object {

    submethod TWEAK() { $jci_TopViewCharacterBehavior or org::allbinary::game::behavior::topview::TopViewCharacterBehavior.jclinit; }

    method jclinit() {
        return if $jci_TopViewCharacterBehavior;
        $jci_TopViewCharacterBehavior = True;
    }

    method initFields_TopViewCharacterBehavior() {
        self;
    }

    method jinit_TopViewCharacterBehavior_0() {
        self.jinit_Object_0();
        self.initFields_TopViewCharacterBehavior();
        self;
    }
    method terrainEvent_6($layer is copy, $direction is copy, $x is copy, $y is copy, $geographicMapInterfaceArray is copy, $geographicMapCellPosition is copy) {
    }
    method terrainMove_4($layer is copy, $geographicMapInterfaceArray is copy, $x is copy, $y is copy) {
    }
    method hasSolidBlock_2($geographicMapInterfaceArray is copy, $geographicMapCellTypeArray is copy) {
        my $size = $geographicMapInterfaceArray.elems;
        my $basicTopViewGeographicMapCellTypeFactory = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray[$index].getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory.jf_BLOCK_CELL_TYPE.isType_1($geographicMapCellTypeArray[$index])) {
                return True;
            }
        }
        }
        return False;
    }
}


JR.register('org::allbinary::game::behavior::topview::TopViewCharacterBehavior', org::allbinary::game::behavior::topview::TopViewCharacterBehavior);

