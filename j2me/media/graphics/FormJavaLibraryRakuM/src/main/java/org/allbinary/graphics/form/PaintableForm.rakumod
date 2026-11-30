# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ABCustomForm;
my $jci_PaintableForm;
my $jsf_PaintableForm__NULL_PAINTABLE_FORM = Any;

class org::allbinary::graphics::form::PaintableForm is org::allbinary::graphics::form::ABCustomForm {
    has $.jf_canvasStrings is rw = Any;
    has $.jf_rectangle is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_formType is rw = Any;

    submethod TWEAK() { $jci_PaintableForm or org::allbinary::graphics::form::PaintableForm.jclinit; }

    method jclinit() {
        return if $jci_PaintableForm;
        $jci_PaintableForm = True;
        org::allbinary::graphics::form::ABCustomForm.jclinit;
        $jsf_PaintableForm__NULL_PAINTABLE_FORM = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_PAINTABLE_FORM() is rw { $jci_PaintableForm or org::allbinary::graphics::form::PaintableForm.jclinit; $jsf_PaintableForm__NULL_PAINTABLE_FORM }

    method initFields_PaintableForm() {
        $!jf_canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_rectangle = JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON;
        $!jf_formType = JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().jf_NULL_FORM_TYPE;
        self;
    }
    method getNullPaintableForm_0() {
        $jci_PaintableForm or org::allbinary::graphics::form::PaintableForm.jclinit;
        if ((JR.same($jsf_PaintableForm__NULL_PAINTABLE_FORM, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_PaintableForm__NULL_PAINTABLE_FORM = JR.c('org::allbinary::graphics::form::PaintableForm').new.jinit_PaintableForm_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.newArray(0, Any), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_PaintableForm__NULL_PAINTABLE_FORM;
    }
    method jinit_PaintableForm_4($title is copy, $items is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABCustomForm_4($title, $items, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_PaintableForm();
        self.setSelectedIndex_1(0);
        self;
    }
    method init_2($rectangle is copy, $formType is copy) {
        $!jf_rectangle = $rectangle;
        my $point = $!jf_rectangle.getPoint_0();
        $!jf_x = $point.getX_0();
        $!jf_y = $point.getY_0();
        $!jf_formType = $formType;
    }
    method getWidth_0() {
        return $!jf_rectangle.getWidth_0();
    }
}


JR.register('org::allbinary::graphics::form::PaintableForm', org::allbinary::graphics::form::PaintableForm);

