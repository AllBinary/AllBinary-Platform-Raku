# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::store::theme::StoreThemeCategoryPathView;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_StoreThemeCategoryPathValidationView;

class org::allbinary::business::category::store::theme::StoreThemeCategoryPathValidationView is org::allbinary::business::category::store::theme::StoreThemeCategoryPathView does org::allbinary::logic::control::validate::ValidationInterface {

    submethod TWEAK() { $jci_StoreThemeCategoryPathValidationView or org::allbinary::business::category::store::theme::StoreThemeCategoryPathValidationView.jclinit; }

    method jclinit() {
        return if $jci_StoreThemeCategoryPathValidationView;
        $jci_StoreThemeCategoryPathValidationView = True;
        org::allbinary::business::category::store::theme::StoreThemeCategoryPathView.jclinit;
    }

    method initFields_StoreThemeCategoryPathValidationView() {
        self;
    }
    method jinit_StoreThemeCategoryPathValidationView_1($categoryInterface is copy) {
        self.jinit_StoreThemeCategoryPathView_1($categoryInterface);
        self.initFields_StoreThemeCategoryPathValidationView();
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


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryPathValidationView', org::allbinary::business::category::store::theme::StoreThemeCategoryPathValidationView);

