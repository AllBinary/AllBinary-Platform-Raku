# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ScrollCurrentSelectionForm;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_CommandCurrentSelectionForm;

class org::allbinary::graphics::form::CommandCurrentSelectionForm is org::allbinary::graphics::form::ScrollCurrentSelectionForm does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_selectedAnimationArray is rw = Any;
    has $.jf_unSelectedAnimationArray is rw = Any;

    submethod TWEAK() { $jci_CommandCurrentSelectionForm or org::allbinary::graphics::form::CommandCurrentSelectionForm.jclinit; }

    method jclinit() {
        return if $jci_CommandCurrentSelectionForm;
        $jci_CommandCurrentSelectionForm = True;
        org::allbinary::graphics::form::ScrollCurrentSelectionForm.jclinit;
    }

    method initFields_CommandCurrentSelectionForm() {
        $!jf_selectedAnimationArray = JR.newArray(16, Any);
        $!jf_unSelectedAnimationArray = JR.newArray(16, Any);
        self;
    }
    method jinit_CommandCurrentSelectionForm_6($title is copy, $items is copy, $border is copy, $moveForSmallScreen is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ScrollCurrentSelectionForm_8($title, $items, JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0(), $border, JR.i32(-3), $moveForSmallScreen, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_CommandCurrentSelectionForm();
        self.initAnimations_0();
        self.addAll_1($items);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        self.updateAll_2($graphics, self.getAllitems_0());
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::updateMeasurement_1($graphics);
    }
    method initAnimations_0() {
        my $nullAnimation = JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0);
        {
            my $index = $!jf_selectedAnimationArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_selectedAnimationArray[$index] = $nullAnimation;
        }
        }
        {
            my $index = $!jf_unSelectedAnimationArray.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $!jf_unSelectedAnimationArray[$index] = $nullAnimation;
        }
        }
    }
    method addAll_1($items is copy) {
        {
            my $index = $items.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            self.addAt_2($index, $items[$index]);
        }
        }
    }
    method addAt_2($index is copy, $item is copy) {
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        my $buttonColor = $basicColorFactory.jf_TRANSPARENT_GREY;
        my $selectedButtonColor = $basicColorFactory.jf_TRANSPARENT_RED;
        my $width = $item.getMinimumWidth_0();
        my $height = $item.getMinimumHeight_0();
        my $adjustedBorder = 3;
        my $offset = (-(JR.arith('PLUS', self.jf_halfBorder, $adjustedBorder)));
        my $rectWidth = JR.arith('MINUS', JR.arith('PLUS', $width, self.jf_border), $adjustedBorder);
        my $rectHeight = JR.arith('MINUS', JR.arith('PLUS', $height, self.jf_border), $adjustedBorder);
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            $!jf_selectedAnimationArray[$index] = JR.c('org::allbinary::animation::vector::RectangleAdjustedAnimation').new.jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        } else {
            $!jf_selectedAnimationArray[$index] = JR.c('org::allbinary::animation::vector::RectangleFilledAdjustedAnimation').new.jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $selectedButtonColor);
        }
        $adjustedBorder = 4;
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            $!jf_unSelectedAnimationArray[$index] = JR.c('org::allbinary::animation::vector::RectangleAdjustedAnimation').new.jinit_RectangleAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        } else {
            $!jf_unSelectedAnimationArray[$index] = JR.c('org::allbinary::animation::vector::RectangleFilledAdjustedAnimation').new.jinit_RectangleFilledAdjustedAnimation_5($rectWidth, $rectHeight, $offset, $offset, $buttonColor);
        }
    }
    method updateAll_2($graphics is copy, $items is copy) {
        {
            my $index = $items.elems;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $items[$index].preMeasurement_1($graphics);
            self.updateAt_2($index, $items[$index]);
        }
        }
    }
    method updateAt_2($index is copy, $item is copy) {
        my $basicColorFactory = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0();
        my $buttonColor = $basicColorFactory.jf_TRANSPARENT_GREY;
        my $selectedButtonColor = $basicColorFactory.jf_TRANSPARENT_RED;
        my $width = $item.getMinimumWidth_0();
        my $height = $item.getMinimumHeight_0();
        my $adjustedBorder = 3;
        my $offset = (-(JR.arith('PLUS', self.jf_halfBorder, $adjustedBorder)));
        my $rectWidth = JR.arith('MINUS', JR.arith('PLUS', $width, self.jf_border), $adjustedBorder);
        my $rectHeight = JR.arith('MINUS', JR.arith('PLUS', $height, self.jf_border), $adjustedBorder);
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            my $rectangleAdjustedAnimation = $!jf_selectedAnimationArray[$index];
            $rectangleAdjustedAnimation.setWidth_1($rectWidth);
            $rectangleAdjustedAnimation.setHeight_1($rectHeight);
            $rectangleAdjustedAnimation.setOffsetX_1($offset);
            $rectangleAdjustedAnimation.setOffsetY_1($offset);
            $rectangleAdjustedAnimation.setBasicColorP_1($selectedButtonColor);
        } else {
            my $rectangleAdjustedAnimation = $!jf_selectedAnimationArray[$index];
            $rectangleAdjustedAnimation.setWidth_1($rectWidth);
            $rectangleAdjustedAnimation.setHeight_1($rectHeight);
            $rectangleAdjustedAnimation.setOffsetX_1($offset);
            $rectangleAdjustedAnimation.setOffsetY_1($offset);
            $rectangleAdjustedAnimation.setBasicColorP_1($selectedButtonColor);
        }
        $adjustedBorder = 4;
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
            my $rectangleAdjustedAnimation = $!jf_unSelectedAnimationArray[$index];
            $rectangleAdjustedAnimation.setWidth_1($rectWidth);
            $rectangleAdjustedAnimation.setHeight_1($rectHeight);
            $rectangleAdjustedAnimation.setOffsetX_1($offset);
            $rectangleAdjustedAnimation.setOffsetY_1($offset);
            $rectangleAdjustedAnimation.setBasicColorP_1($buttonColor);
        } else {
            my $rectangleAdjustedAnimation = $!jf_unSelectedAnimationArray[$index];
            $rectangleAdjustedAnimation.setWidth_1($rectWidth);
            $rectangleAdjustedAnimation.setHeight_1($rectHeight);
            $rectangleAdjustedAnimation.setOffsetX_1($offset);
            $rectangleAdjustedAnimation.setOffsetY_1($offset);
            $rectangleAdjustedAnimation.setBasicColorP_1($buttonColor);
        }
    }
    method getSelectedCommand_0() {
        my $index = self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::getSelectedIndex_0();
        my $commandTextItem = self.get_1($index);
        return $commandTextItem.getCommand_0();
    }
    method append_1($item is copy) {
        my $result = self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::append_1($item);
        self.addAt_2($result, $item);
        return $result;
    }
    method delete_1($itemNum is copy) {
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::delete_1($itemNum);
    }
    method deleteAll_0() {
        self.initAnimations_0();
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::deleteAll_0();
    }
    method insert_2($itemNum is copy, $item is copy) {
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::insert_2($itemNum, $item);
    }
    method set_2($itemNum is copy, $item is copy) {
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::set_2($itemNum, $item);
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::paint_1($graphics);
    }
    method paintItem_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        $!jf_selectedAnimationArray[$index].paintXY_3($graphics, $x, $y);
        return self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::paintItem_5($graphics, $index, $item, $x, $y);
    }
    method paintUnselectedItem_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        $!jf_unSelectedAnimationArray[$index].paintXY_3($graphics, $x, $y);
        return self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::paintUnselectedItem_5($graphics, $index, $item, $x, $y);
    }
}


JR.register('org::allbinary::graphics::form::CommandCurrentSelectionForm', org::allbinary::graphics::form::CommandCurrentSelectionForm);

