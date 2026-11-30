# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::displayable::DisplayableInterface;
my $jci_AllBinaryGameCanvasInterface;

role org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface does org::allbinary::graphics::displayable::DisplayableInterface {
}

class org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AllBinaryGameCanvasInterface;
        $jci_AllBinaryGameCanvasInterface = True;
    }
    
}


JR.register('org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface', org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface);
JR.register('org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface_jstatics', org::allbinary::game::displayable::canvas::AllBinaryGameCanvasInterface_jstatics);
#jdeclare: getLayerManager_0

