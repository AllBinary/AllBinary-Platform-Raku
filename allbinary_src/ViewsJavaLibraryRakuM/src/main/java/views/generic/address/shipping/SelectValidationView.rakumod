# Generated Code Do Not Modify
# package views.generic.address.shipping
use v6.d;
need JR;
need java::lang::Object;
need views::generic::address::shipping::ShippingAddressView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_SelectValidationView;

class views::generic::address::shipping::SelectValidationView is views::generic::address::shipping::ShippingAddressView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_SelectValidationView or views::generic::address::shipping::SelectValidationView.jclinit; }

    method jclinit() {
        return if $jci_SelectValidationView;
        $jci_SelectValidationView = True;
        views::generic::address::shipping::ShippingAddressView.jclinit;
    }

    method initFields_SelectValidationView() {
        self;
    }
    method jinit_SelectValidationView_1($transformInfoInterface is copy) {
        self.jinit_ShippingAddressView_1($transformInfoInterface);
        self.initFields_SelectValidationView();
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


JR.register('views::generic::address::shipping::SelectValidationView', views::generic::address::shipping::SelectValidationView);

