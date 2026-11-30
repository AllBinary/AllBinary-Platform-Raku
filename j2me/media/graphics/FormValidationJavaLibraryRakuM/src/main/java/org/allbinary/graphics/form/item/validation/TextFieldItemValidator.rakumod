# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::ValidatorBase;
my $jci_TextFieldItemValidator;

class org::allbinary::graphics::form::item::validation::TextFieldItemValidator is org::allbinary::logic::control::validate::ValidatorBase {
    has $.jf_textFieldItem is rw = Any;
    has $.jf_min is rw = 0;
    has $.jf_max is rw = 0;
    has $.jf_allowOnEmpty is rw = False;

    submethod TWEAK() { $jci_TextFieldItemValidator or org::allbinary::graphics::form::item::validation::TextFieldItemValidator.jclinit; }

    method jclinit() {
        return if $jci_TextFieldItemValidator;
        $jci_TextFieldItemValidator = True;
        org::allbinary::logic::control::validate::ValidatorBase.jclinit;
    }

    method initFields_TextFieldItemValidator() {
        self;
    }
    method jinit_TextFieldItemValidator_4($textFieldItem is copy, $min is copy, $max is copy, $allowOnEmpty is copy) {
        self.jinit_ValidatorBase_0();
        self.initFields_TextFieldItemValidator();
        $!jf_textFieldItem = $textFieldItem;
        $!jf_min = $min;
        $!jf_max = $max;
        $!jf_allowOnEmpty = $allowOnEmpty;
        self;
    }
    method isValid_0() {
        my $booleanFactory = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0();
        my $result = $booleanFactory.jf_TRUE;
        my $string = $!jf_textFieldItem.getString_0();
        my $textLength = $string.length_0();
        if ((((($textLength == 0) && $!jf_allowOnEmpty)) || (($textLength > $!jf_min) && ($textLength < $!jf_max)))) {
        } else {
            if (($textLength < $!jf_min)) {
                $result = $booleanFactory.jf_FALSE;
            } elsif (($textLength > $!jf_max)) {
                $result = $booleanFactory.jf_FALSE;
            }
        }
        return $result;
    }
    method toList_0() {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $string = $!jf_textFieldItem.getString_0();
        my $textLength = $string.length_0();
        if ((($textLength > $!jf_min) && ($textLength < $!jf_max))) {
        } else {
            my $label = $!jf_textFieldItem.getLabel_0();
            my $name = $label.substring_2(0, JR.i32($label.length_0() - 2));
            if (($textLength < $!jf_min)) {
                $list.add_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($name).append_1(' is to short').toString_0());
            } elsif (($textLength > $!jf_max)) {
                $list.add_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($name).append_1(' is to long').toString_0());
            }
        }
        return $list;
    }
}


JR.register('org::allbinary::graphics::form::item::validation::TextFieldItemValidator', org::allbinary::graphics::form::item::validation::TextFieldItemValidator);

