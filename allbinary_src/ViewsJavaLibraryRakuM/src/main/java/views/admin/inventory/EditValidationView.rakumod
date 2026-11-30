# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::InventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_EditValidationView;

class views::admin::inventory::EditValidationView is views::admin::inventory::InventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_id is rw = Any;

    submethod TWEAK() { $jci_EditValidationView or views::admin::inventory::EditValidationView.jclinit; }

    method jclinit() {
        return if $jci_EditValidationView;
        $jci_EditValidationView = True;
        views::admin::inventory::InventoryItemView.jclinit;
    }

    method initFields_EditValidationView() {
        self;
    }
    method jinit_EditValidationView_1($transformInfoInterface is copy) {
        self.jinit_InventoryItemView_2($transformInfoInterface, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_EditValidationView();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        my $hashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1(self.jf_request).toHashMap_0();
        if ((!($hashMap).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Request Params Found'));
        }
        $!jf_id = $hashMap.get_1(self.jf_basicItemData.jf_ID);
    }
    method isValid_0() {
        if (((!($!jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_id)))) {
            return False;
        }
        self.jf_itemInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1($!jf_id);
        if ((!(self.jf_itemInterface).defined)) {
            return False;
        }
        my $downloadable = JR.c('java::lang::Integer').parseInt_1(self.jf_itemInterface.getDownloads_0());
        if (($downloadable != 0)) {
            my $downloadItemsEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0();
            self.jf_downloadableItemVector = $downloadItemsEntity.getForItem_1(self.jf_itemInterface.getId_0());
        }
        return True;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (((!($!jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_id)))) {
            $stringBuffer.append_1('Id is not valid.<br />');
        }
        if ((!(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1($!jf_id)).defined)) {
            $stringBuffer.append_1('Item does not exist.<br />');
        }
        return $stringBuffer.toString_0();
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::InventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::EditValidationView', views::admin::inventory::EditValidationView);

