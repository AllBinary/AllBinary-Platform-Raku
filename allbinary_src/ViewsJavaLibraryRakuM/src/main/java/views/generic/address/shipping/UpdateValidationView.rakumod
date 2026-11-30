# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UpdateValidationView;

class views::generic::address::shipping::UpdateValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_UpdateValidationView or views::generic::address::shipping::UpdateValidationView.jclinit; }

    method jclinit() {
        return if $jci_UpdateValidationView;
        $jci_UpdateValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_UpdateValidationView() {
        self;
    }
    method jinit_UpdateValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_UpdateValidationView();
        self;
    }
    method isValid_0() {
        self.jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1(self.getRequest_0());
        if ((JR.same(self.jf_streetAddress.isValid_0(), False))) {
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


JR.register('views::generic::address::shipping::UpdateValidationView', views::generic::address::shipping::UpdateValidationView);

