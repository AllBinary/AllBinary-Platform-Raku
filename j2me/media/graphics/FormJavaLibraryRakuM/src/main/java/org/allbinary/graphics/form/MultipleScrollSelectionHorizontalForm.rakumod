# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ScrollSelectionForm;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_MultipleScrollSelectionHorizontalForm;

class org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm is org::allbinary::graphics::form::ScrollSelectionForm does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_rectPaintable is rw = Any;
    has $.jf_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable is rw = Any;
    has $.jf_backgroundColor is rw = 0;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_logged is rw = False;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_MultipleScrollSelectionHorizontalForm or org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm.jclinit; }

    method jclinit() {
        return if $jci_MultipleScrollSelectionHorizontalForm;
        $jci_MultipleScrollSelectionHorizontalForm = True;
        org::allbinary::graphics::form::ScrollSelectionForm.jclinit;
    }

    method initFields_MultipleScrollSelectionHorizontalForm() {
        $!jf_rectPaintable = JR.c('org::allbinary::graphics::paint::NullPaintable').getInstance_0();
        $!jf_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::ItemIndexPaintable').getInstance_0();
        $!jf_backgroundColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_TRANSPARENT_GREY.intValue_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_logged = False;
        $!jf_fontHeight = 0;
        self;
    }
    method createForm_7($title is copy, $items is copy, $rectangle is copy, $formType is copy, $border is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        $jci_MultipleScrollSelectionHorizontalForm or org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm.jclinit;
        my $scrollSelectionForm = JR.c('org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm').new.jinit_MultipleScrollSelectionHorizontalForm_6($title, $items, JR.c('org::allbinary::graphics::form::ItemPaintableFactory').getInstance_0(), $border, $backgroundBasicColor, $foregroundBasicColor);
        $scrollSelectionForm.init_2($rectangle, $formType);
        return $scrollSelectionForm;
    }
    method jinit_MultipleScrollSelectionHorizontalForm_6($title is copy, $items is copy, $formPaintableFactory is copy, $border is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ScrollSelectionForm_7($title, $items, $formPaintableFactory, $border, 3, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_MultipleScrollSelectionHorizontalForm();
        if ((JR.c('org::allbinary::J2MEUtil').isJ2ME_0() || JR.c('org::allbinary::J2MEUtil').isHTML_0())) {
        } else {
            $!jf_rectPaintable = JR.c('org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable').new.jinit_MultipleScrollSelectionFormRectPaintable_1(self);
        }
        self;
    }
    method fillRect_1($graphics is copy) {
        $graphics.setColor_1($!jf_backgroundColor);
        $graphics.fillRect_4(self.jf_x, self.jf_y, self.jf_rectangle.getWidth_0(), self.jf_rectangle.getHeight_0());
    }
    method init_2($rectangle is copy, $formType is copy) {
        self.org::allbinary::graphics::form::ScrollSelectionForm::init_2($rectangle, $formType);
        my $formTypeFactory = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0();
        if ((JR.same($formType, $formTypeFactory.jf_HORIZONTAL_FORM))) {
            $!jf_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable').new.jinit_MultipleScrollSelectionFormHorizontalPaintable_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_VERTICAL_CENTER_FORM))) {
            $!jf_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = JR.c('org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable').new.jinit_MultipleScrollSelectionFormVerticalPaintable_1(self);
        } elsif ((JR.same($formType, $formTypeFactory.jf_NULL_FORM_TYPE))) {
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($formTypeFactory.jf_UNK));
        }
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paintHorizontal_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        my $dx2 = JR.arith('PLUS', self.paintItem_5($graphics, $index, $item, $dx, $dy), self.jf_border);
        self.jf_paintable.paint_4($graphics, $index, $dx, $dy);
        $dx = $dx2;
        return $dx;
    }
    method paintVertical_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        self.paintItem_5($graphics, $index, $item, $dx, $dy);
        self.jf_paintable.paint_4($graphics, $index, $dx, $dy);
        return $dx;
    }
    method getStartIndex_0() {
        return self.getSelectedIndex_0();
    }
    method paint_1($graphics is copy) {
        {
            $!jf_myFontProcessor.process_1($graphics);
            my $start = self.getStartIndex_0();
            my $size = self.size_0();
            my $dx = self.jf_x;
            my $dy = self.jf_y;
            $!jf_rectPaintable.paint_1($graphics);
            $graphics.drawString_4(self.getTitle_0(), self.jf_x, JR.arith('MINUS', self.jf_y, $!jf_fontHeight), 0);
            my $item = Any;
            {
                my $index = $start;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $item = self.get_1($index);
                if (($dx >= self.jf_rectangle.getMaxX_0())) {
                    if ($!jf_logged) {
                    } else {
                        $!jf_logged = True;
                        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('painting beyond maxx: ').appendint_1(self.jf_rectangle.getMaxX_0()).toString_0(), self, self.jf_canvasStrings.jf_PAINT);
                    }
                }
                $dx = $!jf_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint_5($graphics, $index, $item, $dx, $dy);
            }
            }
            CATCH { default {
                my $jcaughtN77201 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77201, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77201;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_canvasStrings.jf_PAINT);
                } else {
                    JR.throw($jcaughtN77201);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm', org::allbinary::graphics::form::MultipleScrollSelectionHorizontalForm);

