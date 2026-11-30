# Generated Code Do Not Modify
# package views.admin.payment.gateway
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_GatewayValidationView;

class views::admin::payment::gateway::GatewayValidationView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_GatewayValidationView or views::admin::payment::gateway::GatewayValidationView.jclinit; }

    method jclinit() {
        return if $jci_GatewayValidationView;
        $jci_GatewayValidationView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_GatewayValidationView() {
        self;
    }
    method jinit_GatewayValidationView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_GatewayValidationView();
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
        return JR.c('views::admin::payment::gateway::GatewayView').new.jinit_GatewayView_1(self.getTransformInfoInterface_0()).view_0();
    }
    method getTransformInfoInterface_0() {
        return self.views::business::context::modules::storefront::HttpStoreComponentView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::payment::gateway::GatewayValidationView', views::admin::payment::gateway::GatewayValidationView);

