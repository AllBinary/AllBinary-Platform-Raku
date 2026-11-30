# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_SetValidationView;

class views::generic::address::shipping::SetValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_SetValidationView or views::generic::address::shipping::SetValidationView.jclinit; }

    method jclinit() {
        return if $jci_SetValidationView;
        $jci_SetValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_SetValidationView() {
        self;
    }
    method jinit_SetValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_SetValidationView();
        self;
    }
    method isValid_0() {
        return True;
    }
    method validationInfo_0() {
        return JR.c('org::allbinary::globals::MESSAGES').jsget_CONTACTADMIN;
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


JR.register('views::generic::address::shipping::SetValidationView', views::generic::address::shipping::SetValidationView);

