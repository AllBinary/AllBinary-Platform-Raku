# Generated Code Do Not Modify
# package org.allbinary.game.part
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::part::PartInterface;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_CountedLayerInterfaceFactoryPart;
my $jsf_CountedLayerInterfaceFactoryPart__NULL_COUNTED_LAYER_INTERFACE_FACTORY = Any;

class org::allbinary::game::part::CountedLayerInterfaceFactoryPart is java::lang::Object does org::allbinary::game::part::PartInterface does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_animationInterface is rw = Any;
    has $.jf_total is rw = 0;
    has $.jf_totalString is rw = Any;
    has $.jf_xOffset is rw = 0;
    has $.jf_countedPickedUpLayerInterfaceFactory is rw = Any;
    has $.jf_primitiveLongUtil is rw = Any;

    submethod TWEAK() { $jci_CountedLayerInterfaceFactoryPart or org::allbinary::game::part::CountedLayerInterfaceFactoryPart.jclinit; }

    method jclinit() {
        return if $jci_CountedLayerInterfaceFactoryPart;
        $jci_CountedLayerInterfaceFactoryPart = True;
        $jsf_CountedLayerInterfaceFactoryPart__NULL_COUNTED_LAYER_INTERFACE_FACTORY = JR.c('org::allbinary::game::part::CountedLayerInterfaceFactoryPart').new.jinit_CountedLayerInterfaceFactoryPart_2(0, JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY);
    }
    method jsget_NULL_COUNTED_LAYER_INTERFACE_FACTORY() is rw { $jci_CountedLayerInterfaceFactoryPart or org::allbinary::game::part::CountedLayerInterfaceFactoryPart.jclinit; $jsf_CountedLayerInterfaceFactoryPart__NULL_COUNTED_LAYER_INTERFACE_FACTORY }

    method initFields_CountedLayerInterfaceFactoryPart() {
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_animationInterface = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        $!jf_totalString = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_CHAR_ARRAY;
        $!jf_countedPickedUpLayerInterfaceFactory = JR.c('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory').jsget_NULL_COUNTED_PICKUP_LAYER_FACTORY;
        self;
    }
    method jinit_CountedLayerInterfaceFactoryPart_2($total is copy, $countedPickedUpLayerInterfaceFactory is copy) {
        self.jinit_Object_0();
        self.initFields_CountedLayerInterfaceFactoryPart();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1(1000);
        self.init_2($total, $countedPickedUpLayerInterfaceFactory);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        self.setXOffset_1(JR.i32($font.charsWidth_3($!jf_totalString, 0, $!jf_primitiveLongUtil.getCurrentTotalDigits_0()) + (JR.shr($font.getSize_0(), 1))));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method init_2($total is copy, $countedPickedUpLayerInterfaceFactory is copy) {
        self.setCountedPickedUpLayerInterfaceFactory_1($countedPickedUpLayerInterfaceFactory);
        $!jf_total = $total;
    }
    method getInstance_4($hashtable is copy, $x is copy, $y is copy, $z is copy) {
        if (($!jf_total > 0)) {
            self.setTotal_1(JR.i32($!jf_total - 1));
            return self.getCountedPickedUpLayerInterfaceFactory_0().getNextInstance_4($hashtable, $x, $y, $z);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No more left. Could use a listener to automatically remove'));
        }
    }
    method getTotal_0() {
        return $!jf_total;
    }
    method setTotal_1($total is copy) {
        $!jf_total = $total;
        $!jf_totalString = $!jf_primitiveLongUtil.getCharArray_1($total);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
    }
    method paintThreed_1($graphics is copy) {
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
    method setAnimationInterface_1($animationInterface is copy) {
        $!jf_animationInterface = $animationInterface;
    }
    method getXOffset_0() {
        return $!jf_xOffset;
    }
    method setXOffset_1($totalStringWidth is copy) {
        $!jf_xOffset = $totalStringWidth;
    }
    method getTotalString_0() {
        return $!jf_totalString;
    }
    method getCountedPickedUpLayerInterfaceFactory_0() {
        return $!jf_countedPickedUpLayerInterfaceFactory;
    }
    method setCountedPickedUpLayerInterfaceFactory_1($countedPickedUpLayerInterfaceFactory is copy) {
        $!jf_countedPickedUpLayerInterfaceFactory = $countedPickedUpLayerInterfaceFactory;
    }
}


JR.register('org::allbinary::game::part::CountedLayerInterfaceFactoryPart', org::allbinary::game::part::CountedLayerInterfaceFactoryPart);

