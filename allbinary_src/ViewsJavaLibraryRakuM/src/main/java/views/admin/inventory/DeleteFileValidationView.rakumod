# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::InventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteFileValidationView;

class views::admin::inventory::DeleteFileValidationView is views::admin::inventory::InventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_id is rw = Any;

    submethod TWEAK() { $jci_DeleteFileValidationView or views::admin::inventory::DeleteFileValidationView.jclinit; }

    method jclinit() {
        return if $jci_DeleteFileValidationView;
        $jci_DeleteFileValidationView = True;
        views::admin::inventory::InventoryItemView.jclinit;
    }

    method initFields_DeleteFileValidationView() {
        self;
    }
    method jinit_DeleteFileValidationView_1($transformInfoInterface is copy) {
        self.jinit_InventoryItemView_2($transformInfoInterface, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_DeleteFileValidationView();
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
        {
            if (((!($!jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_id)))) {
                return False;
            }
            self.jf_itemInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1($!jf_id);
            if ((!(self.jf_itemInterface).defined)) {
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN71038 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71038, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71038;
            return False;
                } else {
                    JR.throw($jcaughtN71038);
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
            if (((!($!jf_id).defined) || (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_id)))) {
                $stringBuffer.append_1('Id is not valid.<br />');
            }
            if ((!(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1($!jf_id)).defined)) {
                $stringBuffer.append_1('Item does not exist.<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71451 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71451, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71451;
            return 'Unkown Validation Error.<br />';
                } else {
                    JR.throw($jcaughtN71451);
                }
            } }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::InventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::DeleteFileValidationView', views::admin::inventory::DeleteFileValidationView);

