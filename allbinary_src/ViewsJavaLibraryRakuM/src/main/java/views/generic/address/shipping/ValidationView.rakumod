# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressesView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::address::shipping::ValidationView is views::generic::address::shipping::ShippingAddressesView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_ValidationView or views::generic::address::shipping::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::address::shipping::ShippingAddressesView.jclinit;
    }

    method initFields_ValidationView() {
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressesView_1($transformInfoInterface);
        self.initFields_ValidationView();
        self;
    }
    method isValid_0() {
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
        self.jf_streetAddressList = $billingAddressesEntity.get_0();
        if ((!(self.jf_streetAddressList).defined)) {
            return False;
        }
        my $size = self.jf_streetAddressList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $streetAddress = self.jf_streetAddressList.get_1($index);
            if ((JR.same($streetAddress.isValid_0(), False))) {
                self.jf_streetAddressList.remove_1($streetAddress);
            }
        }
        }
        if ((self.jf_streetAddressList.size_0() < 1)) {
            return False;
        }
        return True;
    }
    method validationInfo_0() {
        return 'No Shipping Addresses to display.<br />';
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::address::shipping::ShippingAddressesView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::shipping::ValidationView', views::generic::address::shipping::ValidationView);

