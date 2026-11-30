# Generated Code Do Not Modify
# package views.generic.address.billing
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::billing::BillingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddValidationView;

class views::generic::address::billing::AddValidationView is views::generic::address::billing::BillingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_AddValidationView or views::generic::address::billing::AddValidationView.jclinit; }

    method jclinit() {
        return if $jci_AddValidationView;
        $jci_AddValidationView = True;
        views::generic::address::billing::BillingAddressView.jclinit;
    }

    method initFields_AddValidationView() {
        self;
    }
    method jinit_AddValidationView_1($transformInfoInterface is copy) {
        self.jinit_BillingAddressView_1($transformInfoInterface);
        self.initFields_AddValidationView();
        self;
    }
    method isValid_0() {
        self.jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1(self.getRequest_0());
        if ((JR.same(self.jf_streetAddress.isValid_0(), False))) {
            return False;
        }
        return True;
    }
    method validationInfo_0() {
        return self.jf_streetAddress.validationInfo_0();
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


JR.register('views::generic::address::billing::AddValidationView', views::generic::address::billing::AddValidationView);

