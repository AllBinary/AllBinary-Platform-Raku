# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::validation::TextFieldItemValidator;
my $jci_PasswordValidator;

class org::allbinary::graphics::form::item::validation::PasswordValidator is org::allbinary::graphics::form::item::validation::TextFieldItemValidator {

    submethod TWEAK() { $jci_PasswordValidator or org::allbinary::graphics::form::item::validation::PasswordValidator.jclinit; }

    method jclinit() {
        return if $jci_PasswordValidator;
        $jci_PasswordValidator = True;
        org::allbinary::graphics::form::item::validation::TextFieldItemValidator.jclinit;
    }

    method initFields_PasswordValidator() {
        self;
    }
    method jinit_PasswordValidator_4($textFieldItem is copy, $min is copy, $max is copy, $allowOnEmpty is copy) {
        self.jinit_TextFieldItemValidator_4($textFieldItem, $min, $max, $allowOnEmpty);
        self.initFields_PasswordValidator();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::validation::PasswordValidator', org::allbinary::graphics::form::item::validation::PasswordValidator);

