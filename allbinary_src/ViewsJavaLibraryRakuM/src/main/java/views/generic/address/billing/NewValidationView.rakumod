# Generated Code Do Not Modify
# package views.generic.address.billing
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::billing::BillingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewValidationView;

class views::generic::address::billing::NewValidationView is views::generic::address::billing::BillingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_NewValidationView or views::generic::address::billing::NewValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewValidationView;
        $jci_NewValidationView = True;
        views::generic::address::billing::BillingAddressView.jclinit;
    }

    method initFields_NewValidationView() {
        self;
    }
    method jinit_NewValidationView_1($transformInfoInterface is copy) {
        self.jinit_BillingAddressView_1($transformInfoInterface);
        self.initFields_NewValidationView();
        self;
    }
    method isValid_0() {
        self.jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_0();
        return True;
    }
    method validationInfo_0() {
        return 'Please contact the administrator.';
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::address::billing::BillingAddressView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::billing::NewValidationView', views::generic::address::billing::NewValidationView);

