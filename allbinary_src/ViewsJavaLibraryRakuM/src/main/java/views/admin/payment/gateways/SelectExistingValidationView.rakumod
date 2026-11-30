# Generated Code Do Not Modify
# package views.admin.payment.gateways
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_SelectExistingValidationView;

class views::admin::payment::gateways::SelectExistingValidationView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_SelectExistingValidationView or views::admin::payment::gateways::SelectExistingValidationView.jclinit; }

    method jclinit() {
        return if $jci_SelectExistingValidationView;
        $jci_SelectExistingValidationView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_SelectExistingValidationView() {
        self;
    }
    method jinit_SelectExistingValidationView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_SelectExistingValidationView();
        self;
    }
    method isValid_0() {
        return True;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('validationInfo'));
    }
    method toXmlDoc_0() {
        return Any;
    }
    method toXmlNode_1($document is copy) {
        return Any;
    }
    method view_0() {
        return JR.c('views::admin::payment::gateways::SelectExistingView').new.jinit_SelectExistingView_1(self.getTransformInfoInterface_0()).view_0();
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::HttpStoreComponentView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::payment::gateways::SelectExistingValidationView', views::admin::payment::gateways::SelectExistingValidationView);

