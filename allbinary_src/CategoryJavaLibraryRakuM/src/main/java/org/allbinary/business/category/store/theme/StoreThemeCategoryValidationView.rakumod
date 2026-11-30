# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::store::theme::StoreThemeCategoryView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_StoreThemeCategoryValidationView;

class org::allbinary::business::category::store::theme::StoreThemeCategoryValidationView is org::allbinary::business::category::store::theme::StoreThemeCategoryView does org::allbinary::logic::control::validate::ValidationInterface {

    submethod TWEAK() { $jci_StoreThemeCategoryValidationView or org::allbinary::business::category::store::theme::StoreThemeCategoryValidationView.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategoryValidationView;
        $jci_StoreThemeCategoryValidationView = True;
        org::allbinary::business::category::store::theme::StoreThemeCategoryView.jclinit;
    }

    method initFields_StoreThemeCategoryValidationView() {
        self;
    }
    method jinit_StoreThemeCategoryValidationView_1($categoryInterface is copy) {
        self.jinit_StoreThemeCategoryView_1($categoryInterface);
        self.initFields_StoreThemeCategoryValidationView();
        self;
    }
    method isValid_0() {
        return True;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        return 'Error';
    }
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryValidationView', org::allbinary::business::category::store::theme::StoreThemeCategoryValidationView);

