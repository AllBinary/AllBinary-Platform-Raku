# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UpdateTaxValidationView;

class views::generic::address::shipping::UpdateTaxValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_UpdateTaxValidationView or views::generic::address::shipping::UpdateTaxValidationView.jclinit; }

    method jclinit() {
        return if $jci_UpdateTaxValidationView;
        $jci_UpdateTaxValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_UpdateTaxValidationView() {
        self;
    }
    method jinit_UpdateTaxValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_UpdateTaxValidationView();
        self;
    }
    method isValid_0() {
        self.jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1(self.getRequest_0());
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getTransformInfoInterface_0().getStoreName_0());
        if ((JR.same(JR.c('org::allbinary::business::user::commerce::money::tax::TaxFactory').getInstance_0().getInstance_2(self.jf_abeClientInformation, $storeFrontInterface).isValid_2(self.jf_streetAddress, $storeFrontInterface), False))) {
            return False;
        }
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
        my $streetAddressList = $billingAddressesEntity.get_0();
        if ((!($streetAddressList).defined)) {
            return False;
        }
        my $count = 0;
        my $size = $streetAddressList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $aStreetAddress = $streetAddressList.get_1($index);
            if (($aStreetAddress.getName_0().compareTo_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_TAX) == 0)) {
                JR.inc('INT', $count, 1);
            }
        }
        }
        if (($count != 1)) {
            return False;
        }
        return True;
    }
    method validationInfo_0() {
        return 'Unable to update tax location.';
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


JR.register('views::generic::address::shipping::UpdateTaxValidationView', views::generic::address::shipping::UpdateTaxValidationView);

