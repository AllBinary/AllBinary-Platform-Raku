# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::InventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewValidationView;

class views::admin::inventory::NewValidationView is views::admin::inventory::InventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_NewValidationView or views::admin::inventory::NewValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewValidationView;
        $jci_NewValidationView = True;
        views::admin::inventory::InventoryItemView.jclinit;
    }

    method initFields_NewValidationView() {
        self;
    }
    method jinit_NewValidationView_1($transformInfoInterface is copy) {
        self.jinit_InventoryItemView_2($transformInfoInterface, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_NewValidationView();
        self.jf_itemInterface = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItem').new.jinit_BasicItem_0();
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN70550 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70550, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70550;
            return False;
                } else {
                    JR.throw($jcaughtN70550);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        return 'Error Creating New Item';
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::InventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::NewValidationView', views::admin::inventory::NewValidationView);

