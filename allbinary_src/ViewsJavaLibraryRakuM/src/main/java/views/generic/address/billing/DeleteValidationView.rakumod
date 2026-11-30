# Generated Code Do Not Modify
# package views.generic.address.billing
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::billing::BillingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteValidationView;

class views::generic::address::billing::DeleteValidationView is views::generic::address::billing::BillingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_DeleteValidationView or views::generic::address::billing::DeleteValidationView.jclinit; }

    method jclinit() {
        return if $jci_DeleteValidationView;
        $jci_DeleteValidationView = True;
        views::generic::address::billing::BillingAddressView.jclinit;
    }

    method initFields_DeleteValidationView() {
        self;
    }
    method jinit_DeleteValidationView_1($transformInfoInterface is copy) {
        self.jinit_BillingAddressView_1($transformInfoInterface);
        self.initFields_DeleteValidationView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $!jf_value = $httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID);
        self;
    }
    method isValid_0() {
        if (((self.getWeblisketSession_0().getUserName_0()).defined)) {
            return False;
        }
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
        self.jf_streetAddress = $billingAddressesEntity.get_1($!jf_value);
        if ((!(self.jf_streetAddress).defined)) {
            return False;
        }
        return self.jf_streetAddress.isValid_0();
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


JR.register('views::generic::address::billing::DeleteValidationView', views::generic::address::billing::DeleteValidationView);

