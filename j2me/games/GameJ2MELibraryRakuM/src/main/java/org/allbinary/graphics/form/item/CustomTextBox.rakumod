# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCommandCanvas;
need org::allbinary::game::input::event::RawKeyEventListener;
my $jci_CustomTextBox;

class org::allbinary::graphics::form::item::CustomTextBox is org::allbinary::game::displayable::canvas::GameCommandCanvas does org::allbinary::game::input::event::RawKeyEventListener {
    has $.jf_textFieldItem is rw = Any;
    has $.jf_inputFactory is rw = Any;

    submethod TWEAK() { $jci_CustomTextBox or org::allbinary::graphics::form::item::CustomTextBox.jclinit; }

    method jclinit() {
        return if $jci_CustomTextBox;
        $jci_CustomTextBox = True;
        org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit;
    }

    method initFields_CustomTextBox() {
        $!jf_inputFactory = JR.c('org::allbinary::game::input::InputFactory').getInstance_0();
        self;
    }
    method jinit_CustomTextBox_8($cmdListener is copy, $label is copy, $text is copy, $maxSize is copy, $constraints is copy, $font is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_GameCommandCanvas_4($cmdListener, $label, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_CustomTextBox();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $textFieldItem = JR.c('org::allbinary::graphics::form::item::ABTextFieldItem').new.jinit_ABTextFieldItem_10(self, JR.c('org::allbinary::graphics::form::item::validation::TextItemVisitor').new.jinit_TextItemVisitor_0(), $stringUtil.jf_EMPTY_STRING, $stringUtil.jf_EMPTY_STRING, $maxSize, 0, $stringUtil.jf_EMPTY_STRING, $font, $backgroundBasicColor, $foregroundBasicColor);
        $textFieldItem.setString_1($text);
        $!jf_textFieldItem = $textFieldItem;
        self.setTitle_1($label);
        self;
    }
    method submit_0() {
    }
    method onEventRaw_3($keyCode is copy, $deviceId is copy, $repeated is copy) {
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_commonStrings.jf_START).appendint_1($keyCode).toString_0(), self, 'onEvent');
        self.keyPressedByDevice_2($keyCode, $deviceId);
    }
    method keyPressed_1($keyCode is copy) {
        self.keyPressedByDevice_2($keyCode, 0);
    }
    method keyReleased_1($keyCode is copy) {
        self.keyReleasedByDevice_2($keyCode, 0);
    }
    method keyRepeated_1($keyCode is copy) {
        self.keyRepeatedByDevice_2($keyCode, 0);
    }
    method keyPressedByDevice_2($keyCode is copy, $deviceId is copy) {
        {
            self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).appendint_1($keyCode).toString_0(), self, self.jf_gameInputStrings.jf_KEY_PRESSED);
            my $platformKeyFactory = JR.c('org::allbinary::game::input::PlatformKeyFactory').getInstance_0();
            my $input = $!jf_inputFactory.getInstanceById_1($keyCode);
            if ($platformKeyFactory.isSubmission_1($input)) {
                self.submit_0();
            } else {
                $!jf_textFieldItem.keyPressed_1($keyCode);
            }
            CATCH { default {
                my $jcaughtN84472 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84472, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84472;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_gameInputStrings.jf_KEY_PRESSED, $e);
                } else {
                    JR.throw($jcaughtN84472);
                }
            } }
        }
    }
    method keyReleasedByDevice_2($keyCode is copy, $deviceId is copy) {
    }
    method paint_1($graphics is copy) {
        $graphics.setColor_1(self.jf_backgroundColor);
        $graphics.fillRect_4(0, 0, self.jf_displayInfo.getLastWidth_0(), self.jf_displayInfo.getLastHeight_0());
        $graphics.setColor_1(self.jf_foregroundColor);
        if ((!JR.c('org::allbinary::J2MEUtil').isJ2ME_0())) {
            $graphics.drawString_4(self.getTitle_0(), 8, 1, 0);
        }
        self.paintXY_3($graphics, 8, JR.i32($graphics.getFont_0().getHeight_0() + 2));
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::paint_1($graphics);
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_textFieldItem.paintXY_3($graphics, $x, $y);
    }
    method getTextFieldItem_0() {
        return $!jf_textFieldItem;
    }
}


JR.register('org::allbinary::graphics::form::item::CustomTextBox', org::allbinary::graphics::form::item::CustomTextBox);

