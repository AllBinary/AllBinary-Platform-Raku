# Generated Code Do Not Modify
# package views.generic.address.billing
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::billing::BillingAddressesView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::address::billing::ValidationView is views::generic::address::billing::BillingAddressesView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_ValidationView or views::generic::address::billing::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::address::billing::BillingAddressesView.jclinit;
    }

    method initFields_ValidationView() {
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_BillingAddressesView_1($transformInfoInterface);
        self.initFields_ValidationView();
        self;
    }
    method isValid_0() {
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
        self.jf_streetAddresses = $billingAddressesEntity.get_0();
        if ((!(self.jf_streetAddresses).defined)) {
            return False;
        }
        if ((self.jf_streetAddresses.size_0() < 1)) {
            return False;
        }
        return True;
    }
    method validationInfo_0() {
        return 'No Billing Addresses to display.<br />';
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::address::billing::BillingAddressesView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::billing::ValidationView', views::generic::address::billing::ValidationView);

