# Generated Code Do Not Modify
# package views.admin.inventory.download
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::download::DownloadableInventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteFileValidationView;

class views::admin::inventory::download::DeleteFileValidationView is views::admin::inventory::download::DownloadableInventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_downloadItemId is rw = Any;

    submethod TWEAK() { $jci_DeleteFileValidationView or views::admin::inventory::download::DeleteFileValidationView.jclinit; }

    method jclinit() {
        return if $jci_DeleteFileValidationView;
        $jci_DeleteFileValidationView = True;
        views::admin::inventory::download::DownloadableInventoryItemView.jclinit;
    }

    method initFields_DeleteFileValidationView() {
        self;
    }
    method jinit_DeleteFileValidationView_1($transformInfoInterface is copy) {
        self.jinit_DownloadableInventoryItemView_2($transformInfoInterface, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_DeleteFileValidationView();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        my $hashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1(self.jf_request).toHashMap_0();
        if ((!($hashMap).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Request Params Found'));
        }
        self.jf_id = $hashMap.get_1(self.jf_basicItemData.jf_ID);
        $!jf_downloadItemId = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID);
    }
    method isValid_0() {
        {
            if (((!(self.jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1(self.jf_id)))) {
                return False;
            }
            my $inventoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            self.jf_itemInterface = $inventoryEntity.getItem_1(self.jf_id);
            if ((!(self.jf_itemInterface).defined)) {
                return False;
            }
            my $downloadItemsEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0();
            my $vector = $downloadItemsEntity.getForItem_2(self.jf_id, $!jf_downloadItemId);
            if (($vector.size_0() != 1)) {
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN74315 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74315, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74315;
            return False;
                } else {
                    JR.throw($jcaughtN74315);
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
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (((!(self.jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1(self.jf_id)))) {
                $stringBuffer.append_1('Id is not valid.<br />');
            }
            if ((!(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1(self.jf_id)).defined)) {
                $stringBuffer.append_1('Item does not exist.<br />');
            }
            my $downloadItemsEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0();
            my $vector = $downloadItemsEntity.getForItem_2(self.jf_id, $!jf_downloadItemId);
            if (($vector.size_0() == 0)) {
                $stringBuffer.append_1('DownloadItem does not exist.<br />');
            }
            if (($vector.size_0() > 1)) {
                $stringBuffer.append_1('To Many DownloadItems exist.<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN74942 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74942, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74942;
            return 'Unkown Validation Error.<br />';
                } else {
                    JR.throw($jcaughtN74942);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::download::DownloadableInventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::download::DeleteFileValidationView', views::admin::inventory::download::DeleteFileValidationView);

