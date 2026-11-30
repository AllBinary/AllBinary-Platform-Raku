# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationView;

class views::generic::address::shipping::EditValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_EditValidationView or views::generic::address::shipping::EditValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationView;
        $jci_EditValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_EditValidationView() {
        self;
    }
    method jinit_EditValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_EditValidationView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        $!jf_value = $httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID);
        self;
    }
    method isValid_0() {
        if (((self.getWeblisketSession_0().getUserName_0()).defined)) {
            return False;
        }
        my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(self.getWeblisketSession_0().getUserName_0());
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
        return self.views::generic::address::shipping::ShippingAddressView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::address::shipping::EditValidationView', views::generic::address::shipping::EditValidationView);

