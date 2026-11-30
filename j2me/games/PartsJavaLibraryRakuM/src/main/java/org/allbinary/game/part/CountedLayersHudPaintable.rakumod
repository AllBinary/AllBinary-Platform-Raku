# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::PaintableInterface;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_CountedLayersHudPaintable;
my $jsf_CountedLayersHudPaintable__XXStringWidth = 0;

class org::allbinary::game::part::CountedLayersHudPaintable is java::lang::Object does org::allbinary::graphics::paint::PaintableInterface does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_partInterfaceArray is rw = Any;
    has $.jf_countedTotalStringColor is rw = 0;
    has $.jf_countedPartsBorder is rw = 0;
    has $.jf_startIndex is rw = 0;
    has $.jf_dropSize is rw = 0;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_CountedLayersHudPaintable or org::allbinary::game::part::CountedLayersHudPaintable.jclinit; }

    method jclinit() {
        return if $jci_CountedLayersHudPaintable;
        $jci_CountedLayersHudPaintable = True;
    }
    method jsget_XXStringWidth() is rw { $jci_CountedLayersHudPaintable or org::allbinary::game::part::CountedLayersHudPaintable.jclinit; $jsf_CountedLayersHudPaintable__XXStringWidth }

    method initFields_CountedLayersHudPaintable() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        self;
    }
    method jinit_CountedLayersHudPaintable_5($partInterfaceArray is copy, $dropSize is copy, $startIndex is copy, $countedTotalStringColor is copy, $countedPartsBorder is copy) {
        self.jinit_Object_0();
        self.initFields_CountedLayersHudPaintable();
        $!jf_partInterfaceArray = $partInterfaceArray;
        $!jf_startIndex = $startIndex;
        $!jf_countedTotalStringColor = $countedTotalStringColor;
        $!jf_countedPartsBorder = $countedPartsBorder;
        $!jf_dropSize = $dropSize;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_height = $font.getHeight_0();
        if (($!jf_dropSize > $font.getHeight_0())) {
            $!jf_height = $!jf_dropSize;
        }
        if (($jsf_CountedLayersHudPaintable__XXStringWidth == 0)) {
            my $XXString = 'XX';
            $jsf_CountedLayersHudPaintable__XXStringWidth = $font.stringWidth_1($XXString);
        }
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $lastWidth = $!jf_displayInfoSingleton.getLastWidth_0();
        my $widthEdge = JR.i32($lastWidth - $!jf_dropSize);
        my $size = $!jf_partInterfaceArray.elems;
        my $count = 0;
        my $y = 0;
        my $countedLayerInterfaceFactory = Any;
        my $pickedUpLayerInterfaceFactoryInterface = Any;
        my $layerInterface = Any;
        my $charArray = Any;
        {
            my $index = $!jf_startIndex;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $countedLayerInterfaceFactory = $!jf_partInterfaceArray[$index];
            if (($countedLayerInterfaceFactory.getTotal_0() > 0)) {
                $pickedUpLayerInterfaceFactoryInterface = $countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0();
                $layerInterface = $pickedUpLayerInterfaceFactoryInterface.getIconLayer_0();
                $y = JR.i32(40 + (JR.i32($count * $!jf_height)));
                $layerInterface.setPosition_3($widthEdge, $y, $layerInterface.getZP_0());
                $layerInterface.paint_1($graphics);
                $graphics.setColor_1($!jf_countedTotalStringColor);
                $countedLayerInterfaceFactory.paint_1($graphics);
                $charArray = $countedLayerInterfaceFactory.getTotalString_0();
                $graphics.drawChars_6($charArray, 0, $charArray.elems, JR.i32($widthEdge - $countedLayerInterfaceFactory.getXOffset_0()), $y, 0);
                JR.inc('INT', $count, 1);
            }
        }
        }
        if (($count > 0)) {
            $graphics.setColor_1($!jf_countedPartsBorder);
            $graphics.drawRect_4(JR.i32($lastWidth - (JR.i32($jsf_CountedLayersHudPaintable__XXStringWidth + $!jf_dropSize))), 40, JR.i32($jsf_CountedLayersHudPaintable__XXStringWidth + $!jf_dropSize), JR.i32((JR.i32($count * $!jf_height)) + 3));
        }
    }
    method paintThreed_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::part::CountedLayersHudPaintable', org::allbinary::game::part::CountedLayersHudPaintable);

