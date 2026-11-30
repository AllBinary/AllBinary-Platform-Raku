# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::validation::TextFieldItemValidator;
my $jci_UsernameValidator;

class org::allbinary::graphics::form::item::validation::UsernameValidator is org::allbinary::graphics::form::item::validation::TextFieldItemValidator {

    submethod TWEAK() { $jci_UsernameValidator or org::allbinary::graphics::form::item::validation::UsernameValidator.jclinit; }

    method jclinit() {
        return if $jci_UsernameValidator;
        $jci_UsernameValidator = True;
        org::allbinary::graphics::form::item::validation::TextFieldItemValidator.jclinit;
    }

    method initFields_UsernameValidator() {
        self;
    }
    method jinit_UsernameValidator_4($textFieldItem is copy, $min is copy, $max is copy, $allowOnEmpty is copy) {
        self.jinit_TextFieldItemValidator_4($textFieldItem, $min, $max, $allowOnEmpty);
        self.initFields_UsernameValidator();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::validation::UsernameValidator', org::allbinary::graphics::form::item::validation::UsernameValidator);

