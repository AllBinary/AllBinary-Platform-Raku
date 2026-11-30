# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameLayerUtil;

class org::allbinary::game::layer::GameLayerUtil is java::lang::Object {

    submethod TWEAK() { $jci_GameLayerUtil or org::allbinary::game::layer::GameLayerUtil.jclinit; }

    method jclinit() {
        return if $jci_GameLayerUtil;
        $jci_GameLayerUtil = True;
    }

    method initFields_GameLayerUtil() {
        self;
    }
    method jinit_GameLayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_GameLayerUtil();
        self;
    }
    method isOnScreen_1($layer is copy) {
        $jci_GameLayerUtil or org::allbinary::game::layer::GameLayerUtil.jclinit;
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $viewPosition = $layer.getViewPosition_0();
        return JR.c('org::allbinary::game::layer::GameLayerUtil').isInside_8($viewPosition.getX_0(), $viewPosition.getY_0(), $viewPosition.getX2_0(), $viewPosition.getY2_0(), 0, 0, $displayInfo.getLastWidth_0(), $displayInfo.getLastHeight_0());
    }
    method isInside_8($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $rect2X1 is copy, $rect2Y1 is copy, $rect2X2 is copy, $rect2Y2 is copy) {
        $jci_GameLayerUtil or org::allbinary::game::layer::GameLayerUtil.jclinit;
        if ((((($rectX1 > $rect2X1) && ($rectX2 < $rect2X2)) && ($rectY1 > $rect2Y1)) && ($rectY2 < $rect2Y2))) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::game::layer::GameLayerUtil', org::allbinary::game::layer::GameLayerUtil);

