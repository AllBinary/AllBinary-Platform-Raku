# Generated Code Do Not Modify
# package views.generic.basket.mini
use v6.d;
need JR;
need java::lang::Object;
need views::generic::basket::mini::MiniBasketView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationView;

class views::generic::basket::mini::ValidationView is views::generic::basket::mini::MiniBasketView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_ValidationView or views::generic::basket::mini::ValidationView.jclinit; }

    method jclinit() {
        return if $jci_ValidationView;
        $jci_ValidationView = True;
        views::generic::basket::mini::MiniBasketView.jclinit;
    }

    method initFields_ValidationView() {
        self;
    }
    method jinit_ValidationView_1($transformInfoInterface is copy) {
        self.jinit_MiniBasketView_1($transformInfoInterface);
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
        return self.views::generic::basket::mini::MiniBasketView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::basket::mini::ValidationView', views::generic::basket::mini::ValidationView);

