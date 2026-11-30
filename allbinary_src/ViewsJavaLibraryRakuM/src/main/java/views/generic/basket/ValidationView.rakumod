# Generated Code Do Not Modify
# package views.generic.basket
use v6.d;
need JR;
need java::lang::Object;
need views::generic::basket::BasketView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::basket::ValidationView is views::generic::basket::BasketView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_ValidationView or views::generic::basket::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::basket::BasketView.jclinit;
    }

    method initFields_ValidationView() {
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_BasketView_1($transformInfoInterface);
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
        return self.views::generic::basket::BasketView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::basket::ValidationView', views::generic::basket::ValidationView);

