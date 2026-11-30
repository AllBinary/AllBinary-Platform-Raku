# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_TaxValidationView;

class views::generic::address::shipping::TaxValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_TaxValidationView or views::generic::address::shipping::TaxValidationView.jclinit; }

    method jclinit() {
        return if $jci_TaxValidationView;
        $jci_TaxValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_TaxValidationView() {
        self;
    }
    method jinit_TaxValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_TaxValidationView();
        self;
    }
    method isValid_0() {
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
        my $streetAddressList = $billingAddressesEntity.get_0();
        if ((!($streetAddressList).defined)) {
            return False;
        }
        my $size = $streetAddressList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $aStreetAddress = $streetAddressList.get_1($index);
            if (($aStreetAddress.getName_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_TAX) == 0)) {
                self.jf_streetAddress = $aStreetAddress;
                return True;
            }
        }
        }
        return False;
    }
    method validationInfo_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::address::shipping::ShippingAddressView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::shipping::TaxValidationView', views::generic::address::shipping::TaxValidationView);

