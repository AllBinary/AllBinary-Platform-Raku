# Generated Code Do Not Modify
# package views.admin.inventory.download
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::download::DownloadableInventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewValidationView;

class views::admin::inventory::download::NewValidationView is views::admin::inventory::download::DownloadableInventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {

    submethod TWEAK() { $jci_NewValidationView or views::admin::inventory::download::NewValidationView.jclinit; }

    method jclinit() {
        return if $jci_NewValidationView;
        $jci_NewValidationView = True;
        views::admin::inventory::download::DownloadableInventoryItemView.jclinit;
    }

    method initFields_NewValidationView() {
        self;
    }
    method jinit_NewValidationView_1($transformInfoInterface is copy) {
        self.jinit_DownloadableInventoryItemView_2($transformInfoInterface, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_NewValidationView();
        self.jf_itemInterface = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItem').new.jinit_BasicItem_0();
        self.jf_downloadableItem = JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem').new.jinit_DownloadableItem_1(self.jf_itemInterface.getId_0());
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN70554 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70554, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70554;
            return False;
                } else {
                    JR.throw($jcaughtN70554);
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
        return 'Error Creating New Downloadable Item';
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::download::DownloadableInventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::download::NewValidationView', views::admin::inventory::download::NewValidationView);

