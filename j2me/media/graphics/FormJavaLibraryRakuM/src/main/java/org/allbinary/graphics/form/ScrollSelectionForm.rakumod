# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::PaintableForm;
my $jci_ScrollSelectionForm;
my $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM = Any;
my $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM = Any;
my $jsf_ScrollSelectionForm__INSIDE_FORM = ' inside form';
my $jsf_ScrollSelectionForm__IS_IN_FORM = 'isInForm';
my $jsf_ScrollSelectionForm__GET_SELECTED_INDEX = 'getSelectedIndexForPoint';

class org::allbinary::graphics::form::ScrollSelectionForm is org::allbinary::graphics::form::PaintableForm {
    has $.jf_rectangleCollisionUtil is rw = Any;
    has $.jf_border is rw = 0;
    has $.jf_halfBorder is rw = 0;
    has $.jf_buttonBasicColor is rw = Any;
    has $.jf_scrollSelectionFormFormTypeItemIndexPaintable is rw = Any;
    has $.jf_formTypeItemIndexDx is rw = Any;
    has $.jf_paintable is rw = Any;
    has $.jf_adjustedExtraBorder is rw = 0;

    submethod TWEAK() { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionForm;
        $jci_ScrollSelectionForm = True;
        org::allbinary::graphics::form::PaintableForm.jclinit;
        $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_SCROLL_SELECTION_FORM() is rw { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM }
    method jsget_NULL_SCROLL_SELECTION_HORIZONTAL_FORM() is rw { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM }
    method jsget_INSIDE_FORM() is rw { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; $jsf_ScrollSelectionForm__INSIDE_FORM }
    method jsget_IS_IN_FORM() is rw { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; $jsf_ScrollSelectionForm__IS_IN_FORM }
    method jsget_GET_SELECTED_INDEX() is rw { $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit; $jsf_ScrollSelectionForm__GET_SELECTED_INDEX }

    method initFields_ScrollSelectionForm() {
        $!jf_rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        $!jf_scrollSelectionFormFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::ItemIndexPaintable').getInstance_0();
        $!jf_formTypeItemIndexDx = JR.c('org::allbinary::graphics::form::ItemIndexDx').getInstance_0();
        $!jf_paintable = JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0();
        self;
    }
    method createForm_6($title is copy, $items is copy, $formPaintableFactory is copy, $border is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit;
        {
            if ((JR.same($formPaintableFactory, JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0()))) {
                return JR.c('org::allbinary::graphics::form::ScrollSelectionForm').new.jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border, JR.i32(-3), $backgroundBasicColor, $foregroundBasicColor);
            } else {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                $logUtil.putF_3($commonStrings.jf_EXCEPTION, $logUtil, $commonStrings.jf_EXCEPTION);
                return JR.c('org::allbinary::graphics::form::PaintableForm').getNullPaintableForm_0();
            }
            CATCH { default {
                my $jcaughtN80204 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80204, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80204;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $logUtil, $commonStrings.jf_EXCEPTION, $e);
            return JR.c('org::allbinary::graphics::form::PaintableForm').getNullPaintableForm_0();
                } else {
                    JR.throw($jcaughtN80204);
                }
            } }
        }
    }
    method getNullScrollSelectionForm_0() {
        $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit;
        if ((JR.same($jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM = JR.c('org::allbinary::graphics::form::ScrollSelectionForm').createForm_6(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.newArray(0, Any), JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0(), 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_FORM;
    }
    method getNullScrollSelectionFormHorizontal_0() {
        $jci_ScrollSelectionForm or org::allbinary::graphics::form::ScrollSelectionForm.jclinit;
        if ((JR.same($jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM = JR.c('org::allbinary::graphics::form::ScrollSelectionForm').createForm_6(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.newArray(0, Any), JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0(), 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_ScrollSelectionForm__NULL_SCROLL_SELECTION_HORIZONTAL_FORM;
    }
    method jinit_ScrollSelectionForm_7($title is copy, $items is copy, $formPaintableFactory is copy, $border is copy, $adjustedExtraBorder is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_PaintableForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_ScrollSelectionForm();
        $!jf_adjustedExtraBorder = $adjustedExtraBorder;
        $!jf_buttonBasicColor = $foregroundBasicColor;
        $!jf_border = $border;
        $!jf_halfBorder = (JR.shr($border, 1));
        $!jf_paintable = $formPaintableFactory.getInstanceItemPaintable_1(self);
        self;
    }
    method init_2($rectangle is copy, $formType is copy) {
        self.org::allbinary::graphics::form::PaintableForm::init_2($rectangle, $formType);
        my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
        if ((JR.same($formType, $formTypeFactory.jf_HORIZONTAL_FORM))) {
            $!jf_scrollSelectionFormFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable').new.jinit_ScrollSelectionFormHorizontalPaintable_1(self);
            $!jf_formTypeItemIndexDx = JR.c('org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx').new.jinit_ScrollSelectionFormHorizontalDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
            $!jf_scrollSelectionFormFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable').new.jinit_ScrollSelectionFormVerticalPaintable_1(self);
            $!jf_formTypeItemIndexDx = JR.c('org::allbinary::graphics::form::ScrollSelectionFormVericalDx').new.jinit_ScrollSelectionFormVericalDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_TEMP_HORIZONTAL_FORM))) {
            $!jf_scrollSelectionFormFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable').new.jinit_ScrollSelectionFormTempHorizontalPaintable_1(self);
            $!jf_formTypeItemIndexDx = JR.c('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx').new.jinit_ScrollSelectionFormTempHorizontalDx_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_NULL_FORM_TYPE))) {
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($formTypeFactory.jf_UNK));
        }
    }
    method paintItemHorizontal_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        my $width = $item.getMinimumWidth_0();
        return JR.i32(JR.i32($x + $width) + $!jf_border);
    }
    method paintItemVertical_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        my $height = $item.getMinimumHeight_0();
        return JR.i32(JR.i32($y + $height) + $!jf_border);
    }
    method paintItemTempHorizontal_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        return 0;
    }
    method getSelectedIndexForPointHorizontalDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return JR.i32($dx - $!jf_halfBorder);
    }
    method getSelectedIndexForPointVerticalDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return JR.i32($dx + self.getDiffX_1($item));
    }
    method getSelectedIndexForPointTempHorizontalDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return JR.i32($dx + self.getDiffX_1($item));
    }
    method append_1($item is copy) {
        return self.org::allbinary::graphics::form::PaintableForm::append_1($item);
    }
    method getSelectedItem_1($point is copy) {
        my $index = self.getSelectedIndexForPoint_1($point);
        if (($index != JR.i32(-1))) {
            return self.get_1($index);
        } else {
            return JR.c('org::allbinary::graphics::form::item::ABCustomItem').getNullInstance_0();
        }
    }
    method getItemIndex_1($item is copy) {
        my $nextItem = Any;
        my $size = self.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextItem = self.get_1($index);
            if ((JR.same($nextItem, $item))) {
                return $index;
            }
        }
        }
        return JR.i32(-1);
    }
    method getStartIndex_0() {
        return 0;
    }
    method getSelectedIndexForPoint_1($point is copy) {
        my $start = self.getStartIndex_0();
        my $size = self.size_0();
        my $dx = self.getDx_0();
        my $dy = self.getDy_0();
        my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($commonLabels.jf_START_LABEL);
        $stringBuffer.appendint_1($start);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($commonLabels.jf_TOTAL_LABEL);
        $stringBuffer.appendint_1($size);
        self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $jsf_ScrollSelectionForm__GET_SELECTED_INDEX);
        my $item = Any;
        my $width = 0;
        my $height = 0;
        my $diffX = 0;
        {
            my $index = $start;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $item = self.get_1($index);
            $width = $item.getMinimumWidth_0();
            $height = $item.getMinimumHeight_0();
            $diffX = $!jf_formTypeItemIndexDx.getDx_4($index, $item, $dx, $dy);
            if ($!jf_rectangleCollisionUtil.isInside_6($diffX, JR.i32($dy - $!jf_halfBorder), JR.i32(JR.i32($diffX + $width) + $!jf_border), JR.i32(JR.i32(JR.i32($dy + $height) + $!jf_halfBorder) + 1), $point.getX_0(), $point.getY_0())) {
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($commonLabels.jf_ITEM_LABEL);
                $stringBuffer.append_1($item.getLabel_0());
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
                $stringBuffer.append_1($commonLabels.jf_INDEX_LABEL);
                $stringBuffer.appendint_1($index);
                self.jf_logUtil.putF_3($stringBuffer.toString_0(), self, $jsf_ScrollSelectionForm__GET_SELECTED_INDEX);
                return $index;
            }
            if ((JR.same(self.jf_formType, $formTypeFactory.jf_HORIZONTAL_FORM))) {
                $dx = JR.i32(JR.i32($dx + $width) + $!jf_border);
                if (($dx > self.jf_rectangle.getMaxX_0())) {
                    last;
                }
            } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
                $dy = JR.i32(JR.i32($dy + $height) + $!jf_border);
                if (($dy > self.jf_rectangle.getMaxY_0())) {
                    last;
                }
            } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_NULL_FORM_TYPE))) {
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($formTypeFactory.jf_UNK));
            }
        }
        }
        return JR.i32(-1);
    }
    method processInputKey_1($gameKeyCode is copy) {
        my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
        if ((self.size_0() == 0)) {
            return JR.i32(-1);
        }
        my $index = self.getSelectedIndex_0();
        if (((JR.same(self.jf_formType, $formTypeFactory.jf_HORIZONTAL_FORM)) || (JR.same(self.jf_formType, $formTypeFactory.jf_TEMP_HORIZONTAL_FORM)))) {
            if ((JR.same($gameKeyCode, JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT))) {
                JR.inc('INT', $index, 1);
            } elsif ((JR.same($gameKeyCode, JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT))) {
                JR.inc('INT', $index, -1);
            }
        } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
            if ((JR.same($gameKeyCode, JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN))) {
                JR.inc('INT', $index, 1);
            } elsif ((JR.same($gameKeyCode, JR.c('javax::microedition::lcdui::Canvas').jsget_UP))) {
                JR.inc('INT', $index, -1);
            }
        } elsif ((JR.same(self.jf_formType, $formTypeFactory.jf_NULL_FORM_TYPE))) {
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($formTypeFactory.jf_UNK));
        }
        my $max = JR.i32(self.size_0() - 1);
        if (($index < 0)) {
            self.setSelectedIndex_1(0);
        } elsif (($index > $max)) {
            self.setSelectedIndex_1($max);
        } else {
            self.setSelectedIndex_1($index);
        }
        return JR.i32(-1);
    }
    method isInForm_1($point is copy) {
        if ($!jf_rectangleCollisionUtil.isInside_6(self.jf_x, JR.arith('MINUS', self.jf_y, $!jf_halfBorder), JR.i32(self.jf_rectangle.getMaxX_0() + $!jf_border), JR.i32(self.jf_rectangle.getMaxY_0() + $!jf_border), $point.getX_0(), $point.getY_0())) {
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($point)).append_1($jsf_ScrollSelectionForm__INSIDE_FORM).toString_0(), self, $jsf_ScrollSelectionForm__IS_IN_FORM);
            return True;
        }
        return False;
    }
    method paintItem_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        $item.paintXY_3($graphics, $x, $y);
        my $width = $item.getMinimumWidth_0();
        my $height = $item.getMinimumHeight_0();
        $graphics.setColor_1(self.getButtonBasicColor_0().intValue_0());
        my $adjustedBorder = 3;
        $graphics.drawRect_4(JR.i32(JR.i32($x - $!jf_halfBorder) - $adjustedBorder), JR.i32(JR.i32($y - $!jf_halfBorder) - $adjustedBorder), JR.i32(JR.i32($width + $!jf_border) + $!jf_adjustedExtraBorder), JR.i32(JR.i32($height + $!jf_border) + $!jf_adjustedExtraBorder));
        return $!jf_scrollSelectionFormFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $x, $y);
    }
    method paintUnselectedItem_5($graphics is copy, $index is copy, $item is copy, $x is copy, $y is copy) {
        $graphics.setColor_1(self.getButtonBasicColor_0().intValue_0());
        $item.paintUnselected_3($graphics, $x, $y);
        return $!jf_scrollSelectionFormFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $x, $y);
    }
    method getDiffX_1($item is copy) {
        return 0;
    }
    method getDx_0() {
        return self.jf_x;
    }
    method getDy_0() {
        return self.jf_y;
    }
    method setButtonBasicColor_1($buttonBasicColor is copy) {
        $!jf_buttonBasicColor = $buttonBasicColor;
    }
    method getButtonBasicColor_0() {
        return $!jf_buttonBasicColor;
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionForm', org::allbinary::graphics::form::ScrollSelectionForm);

