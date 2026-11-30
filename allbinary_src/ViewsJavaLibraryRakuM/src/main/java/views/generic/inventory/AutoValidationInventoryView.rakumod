# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::generic::inventory::InventoryView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AutoValidationInventoryView;

class views::generic::inventory::AutoValidationInventoryView is views::generic::inventory::InventoryView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_AutoValidationInventoryView or views::generic::inventory::AutoValidationInventoryView.jclinit; }

    method jclinit() {
        return if $jci_AutoValidationInventoryView;
        $jci_AutoValidationInventoryView = True;
        views::generic::inventory::InventoryView.jclinit;
    }

    method initFields_AutoValidationInventoryView() {
        self;
    }
    method jinit_AutoValidationInventoryView_1($transformInfoInterface is copy) {
        self.jinit_InventoryView_1($transformInfoInterface);
        self.initFields_AutoValidationInventoryView();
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
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::generic::inventory::InventoryView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::inventory::AutoValidationInventoryView', views::generic::inventory::AutoValidationInventoryView);

