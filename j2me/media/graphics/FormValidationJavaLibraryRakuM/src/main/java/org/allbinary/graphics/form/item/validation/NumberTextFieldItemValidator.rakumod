# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::ValidatorBase;
my $jci_NumberTextFieldItemValidator;

class org::allbinary::graphics::form::item::validation::NumberTextFieldItemValidator is org::allbinary::logic::control::validate::ValidatorBase {
    has $.jf_textFieldItem is rw = Any;
    has $.jf_min is rw = 0;
    has $.jf_max is rw = 0;
    has $.jf_maxChars is rw = 0;

    submethod TWEAK() { $jci_NumberTextFieldItemValidator or org::allbinary::graphics::form::item::validation::NumberTextFieldItemValidator.jclinit; }

    method jclinit() {
        return if $jci_NumberTextFieldItemValidator;
        $jci_NumberTextFieldItemValidator = True;
        org::allbinary::logic::control::validate::ValidatorBase.jclinit;
    }

    method initFields_NumberTextFieldItemValidator() {
        self;
    }
    method jinit_NumberTextFieldItemValidator_4($textFieldItem is copy, $maxChars is copy, $min is copy, $max is copy) {
        self.jinit_ValidatorBase_0();
        self.initFields_NumberTextFieldItemValidator();
        $!jf_textFieldItem = $textFieldItem;
        $!jf_min = $min;
        $!jf_max = $max;
        $!jf_maxChars = $maxChars;
        self;
    }
    method isNumberValid_1($value is copy) {
        return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
    }
    method toNumberVector_1($value is copy) {
        return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method isValid_0() {
        my $result = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
        my $string = $!jf_textFieldItem.getString_0();
        my $textLength = $string.length_0();
        if ((($textLength > 0) && ($textLength < $!jf_maxChars))) {
            {
                JR.c('java::lang::Integer').parseInt_1($!jf_textFieldItem.getString_0());
                CATCH { default {
                    my $jcaughtN74013 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74013, JR.c('java::lang::NumberFormatException'))) {
                        my $e = $jcaughtN74013;
                $result = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
                    } else {
                        JR.throw($jcaughtN74013);
                    }
                } }
            }
        } else {
            if (($textLength < 1)) {
                $result = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
            } elsif (($textLength > $!jf_maxChars)) {
                $result = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
            }
        }
        return $result;
    }
    method toList_0() {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $string = $!jf_textFieldItem.getString_0();
        my $textLength = $string.length_0();
        my $label = $!jf_textFieldItem.getLabel_0();
        my $name = $label.substring_2(0, JR.i32($label.length_0() - 2));
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if ((($textLength > 0) && ($textLength < $!jf_maxChars))) {
            {
                my $number = $smallIntegerSingletonFactory.createInstance_1(JR.c('java::lang::Integer').parseInt_1($!jf_textFieldItem.getString_0()));
                if (($number.intValue_0() > $!jf_min)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0());
                    $list.add_1($stringMaker.append_1($name).append_1(' is to small').toString_0());
                } elsif (($number.intValue_0() > $!jf_max)) {
                    $stringMaker.delete_2(0, $stringMaker.length_0());
                    $list.add_1($stringMaker.append_1($name).append_1(' is to large').toString_0());
                }
                CATCH { default {
                    my $jcaughtN74927 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN74927, JR.c('java::lang::NumberFormatException'))) {
                        my $e = $jcaughtN74927;
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $list.add_1($stringMaker.append_1($name).append_1(' is not a number').toString_0());
                    } else {
                        JR.throw($jcaughtN74927);
                    }
                } }
            }
        } else {
            if (($textLength < 1)) {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $list.add_1($stringMaker.append_1($name).append_1(' is to short').toString_0());
            } elsif (($textLength > $!jf_maxChars)) {
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $list.add_1($stringMaker.append_1($name).append_1(' is to long').toString_0());
            }
        }
        return $list;
    }
}


JR.register('org::allbinary::graphics::form::item::validation::NumberTextFieldItemValidator', org::allbinary::graphics::form::item::validation::NumberTextFieldItemValidator);

