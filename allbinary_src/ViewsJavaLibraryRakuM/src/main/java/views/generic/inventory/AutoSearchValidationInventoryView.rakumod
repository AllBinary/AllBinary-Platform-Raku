# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::generic::inventory::InventorySearch;
my $jci_AutoSearchValidationInventoryView;

class views::generic::inventory::AutoSearchValidationInventoryView is views::generic::inventory::InventorySearch {

    submethod TWEAK() { $jci_AutoSearchValidationInventoryView or views::generic::inventory::AutoSearchValidationInventoryView.jclinit; }

    method jclinit() {
        return if $jci_AutoSearchValidationInventoryView;
        $jci_AutoSearchValidationInventoryView = True;
        views::generic::inventory::InventorySearch.jclinit;
    }

    method initFields_AutoSearchValidationInventoryView() {
        self;
    }
    method jinit_AutoSearchValidationInventoryView_1($searchRequest is copy) {
        self.jinit_InventorySearch_1($searchRequest);
        self.initFields_AutoSearchValidationInventoryView();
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
}


JR.register('views::generic::inventory::AutoSearchValidationInventoryView', views::generic::inventory::AutoSearchValidationInventoryView);

