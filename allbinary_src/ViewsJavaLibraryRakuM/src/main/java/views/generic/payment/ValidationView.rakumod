# Generated Code Do Not Modify
# package views.generic.payment
use v6.d;
need JR;
need java::lang::Object;
need views::generic::payment::PaymentView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::payment::ValidationView is views::generic::payment::PaymentView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_ValidationView or views::generic::payment::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::payment::PaymentView.jclinit;
    }

    method initFields_ValidationView() {
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_PaymentView_1($transformInfoInterface);
        self.initFields_ValidationView();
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
        return JR.c('org::allbinary::globals::MESSAGES').jsget_CONTACTADMIN;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::payment::PaymentView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::payment::ValidationView', views::generic::payment::ValidationView);

