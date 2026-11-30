# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ScrollSelectionForm;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_ScrollCurrentSelectionForm;

class org::allbinary::graphics::form::ScrollCurrentSelectionForm is org::allbinary::graphics::form::ScrollSelectionForm does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_moveForSmallScreen is rw = False;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_processor is rw = Any;
    has $.jf_preItemIndexDx is rw = Any;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_maxWidth is rw = 0;

    submethod TWEAK() { $jci_ScrollCurrentSelectionForm or org::allbinary::graphics::form::ScrollCurrentSelectionForm.jclinit; }

    method jclinit() {
        return if $jci_ScrollCurrentSelectionForm;
        $jci_ScrollCurrentSelectionForm = True;
        org::allbinary::graphics::form::ScrollSelectionForm.jclinit;
    }

    method initFields_ScrollCurrentSelectionForm() {
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_preItemIndexDx = JR.c('org::allbinary::graphics::form::ItemIndexDx').getInstance_0();
        $!jf_maxWidth = 0;
        self;
    }
    method jinit_ScrollCurrentSelectionForm_8($title is copy, $items is copy, $formPaintableFactory is copy, $border is copy, $adjustedExtraBorder is copy, $moveForSmallScreen is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border, $adjustedExtraBorder, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_ScrollCurrentSelectionForm();
        $!jf_moveForSmallScreen = $moveForSmallScreen;
        self;
    }
    method init_2($rectangle is copy, $formType is copy) {
        self.org::allbinary::graphics::form::ScrollSelectionForm::init_2($rectangle, $formType);
        my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
        if ((JR.same($formType, $formTypeFactory.jf_TEMP_HORIZONTAL_FORM))) {
            $!jf_processor = JR.c('org::allbinary::graphics::form::TempHorizontalFormProcessor').new.jinit_TempHorizontalFormProcessor_1(self);
            $!jf_preItemIndexDx = JR.c('org::allbinary::graphics::form::TempHorizontalItemIndexDx').new.jinit_TempHorizontalItemIndexDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_HORIZONTAL_FORM))) {
            $!jf_processor = JR.c('org::allbinary::graphics::form::HorizontalFormProcessor').new.jinit_HorizontalFormProcessor_1(self);
            $!jf_preItemIndexDx = JR.c('org::allbinary::graphics::form::HorizontalItemIndexDx').new.jinit_HorizontalItemIndexDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
            $!jf_processor = JR.c('org::allbinary::graphics::form::VerticalFormProcessor').new.jinit_VerticalFormProcessor_1(self);
            $!jf_preItemIndexDx = JR.c('org::allbinary::graphics::form::VerticalItemIndexDx').new.jinit_VerticalItemIndexDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_NULL_FORM_TYPE))) {
        } else {
            self.jf_logUtil.putF_3($formTypeFactory.jf_UNK, self, self.jf_commonStrings.jf_INIT);
        }
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method updateMeasurement_1($graphics is copy) {
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method processTempHorizontalForm_0() {
        $!jf_dx = JR.arith('PLUS', JR.arith('MINUS', self.jf_x, 30), (JR.shr(self.jf_rectangle.getWidth_0(), 1)));
        $!jf_dy = self.jf_y;
    }
    method processHorizontalForm_0() {
        my $size = self.size_0();
        my $totalWidth = 0;
        my $item = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $item = self.get_1($index);
            $totalWidth = JR.i32($totalWidth + JR.arith('PLUS', $item.getMinimumWidth_0(), self.jf_border));
        }
        }
        $!jf_dx = JR.arith('MINUS', JR.arith('PLUS', self.jf_x, (JR.shr(self.jf_rectangle.getWidth_0(), 1))), (JR.shr($totalWidth, 1)));
        $!jf_dy = JR.arith('PLUS', self.jf_y, (JR.shr(self.jf_rectangle.getHeight_0(), 1)));
        if ($!jf_moveForSmallScreen) {
            my $maxTitleHeight = 175;
            if (($!jf_dy < $maxTitleHeight)) {
                $!jf_dy = $maxTitleHeight;
            }
        }
    }
    method processVerticalForm_0() {
        my $totalHeight = 0;
        my $size = self.size_0();
        my $item2 = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $item2 = self.get_1($index);
            if (($!jf_maxWidth < $item2.getMinimumWidth_0())) {
                $!jf_maxWidth = $item2.getMinimumWidth_0();
            }
            $totalHeight = JR.i32($totalHeight + JR.arith('PLUS', $item2.getMinimumHeight_0(), self.jf_border));
        }
        }
        $!jf_dx = (JR.idiv((JR.i32(self.jf_rectangle.getWidth_0() - $!jf_maxWidth)), 2));
        if ((self.size_0() > 0)) {
            $!jf_dy = JR.arith('PLUS', self.jf_y, (JR.idiv((JR.i32(self.jf_rectangle.getHeight_0() - $totalHeight)), 2)));
            if ($!jf_moveForSmallScreen) {
                my $maxTitleHeight = 175;
                if (($!jf_dy < $maxTitleHeight)) {
                    $!jf_dy = $maxTitleHeight;
                }
            }
        } else {
            $!jf_dy = self.jf_y;
        }
    }
    method getXTempHorizontalForm_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return self.getDiffX_1($item);
    }
    method getXHorizontalForm_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return 0;
    }
    method getXVerticalForm_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return JR.arith('PLUS', self.getDiffX_1($item), self.jf_halfBorder);
    }
    method getDiffX_1($item is copy) {
        return (JR.shr((JR.i32($!jf_maxWidth - $item.getMinimumWidth_0())), 1));
    }
    method getDx_0() {
        return $!jf_dx;
    }
    method getDy_0() {
        return $!jf_dy;
    }
    method paint_1($graphics is copy) {
        {
            $!jf_processor.process_0();
            my $delta = 0;
            my $deltaX = self.getDx_0();
            my $deltaY = self.getDy_0();
            my $size = self.size_0();
            my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
            my $item = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $item = self.get_1($index);
                my $diffX = $!jf_preItemIndexDx.getDx_4($index, $item, $!jf_dx, $!jf_dy);
                if (($index == self.getSelectedIndex_0())) {
                    $delta = self.paintItem_5($graphics, $index, $item, JR.i32($deltaX + $diffX), $deltaY);
                    self.jf_paintable.paint_4($graphics, $index, JR.i32($deltaX + $diffX), $deltaY);
                } else {
                    $delta = self.paintUnselectedItem_5($graphics, $index, $item, JR.i32($deltaX + $diffX), $deltaY);
                    self.jf_paintable.paint_4($graphics, $index, JR.i32($deltaX + $diffX), $deltaY);
                }
                if ((JR.same(self.jf_formType, $formTypeFactory.jf_TEMP_HORIZONTAL_FORM))) {
                } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_HORIZONTAL_FORM))) {
                    $deltaX = $delta;
                } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
                    $deltaY = $delta;
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($formTypeFactory.jf_UNK));
                }
            }
            }
            CATCH { default {
                my $jcaughtN76853 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76853, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76853;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_PAINT, $e);
                } else {
                    JR.throw($jcaughtN76853);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::form::ScrollCurrentSelectionForm', org::allbinary::graphics::form::ScrollCurrentSelectionForm);

