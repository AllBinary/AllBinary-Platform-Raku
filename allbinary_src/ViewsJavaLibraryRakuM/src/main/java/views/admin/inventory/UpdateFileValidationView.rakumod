# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::InventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UpdateFileValidationView;
my $jsf_UpdateFileValidationView__UPDATEPRODUCT = Any;

class views::admin::inventory::UpdateFileValidationView is views::admin::inventory::InventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_UpdateFileValidationView or views::admin::inventory::UpdateFileValidationView.jclinit; }

    method jclinit() {
        return if $jci_UpdateFileValidationView;
        $jci_UpdateFileValidationView = True;
        views::admin::inventory::InventoryItemView.jclinit;
        $jsf_UpdateFileValidationView__UPDATEPRODUCT = JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_UPDATE;
    }
    method jsget_UPDATEPRODUCT() is rw { $jci_UpdateFileValidationView or views::admin::inventory::UpdateFileValidationView.jclinit; $jsf_UpdateFileValidationView__UPDATEPRODUCT }

    method initFields_UpdateFileValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UpdateFileValidationView_1($transformInfoInterface is copy) {
        self.jinit_InventoryItemView_1($transformInfoInterface);
        self.initFields_UpdateFileValidationView();
        self;
    }
    method isValid_0() {
        {
            my $command = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
            if (((!($command).defined) || ($command.compareTo_1($jsf_UpdateFileValidationView__UPDATEPRODUCT) != 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Invalid AdminCommand=') ~ JR.s($command)), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ((JR.same(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation').new.jinit_BasicItemValidation_1(self.jf_itemInterface).isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('BasicItem is not valid', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0());
            $stringBuffer.append_1(self.jf_itemInterface.getCategory_0());
            my $fullCategory = $stringBuffer.toString_0();
            my $categoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullCategory);
            if ((!$categoryFile.isDirectory_0())) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Category Does Not Exist: ') ~ JR.s($fullCategory)), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $inventoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            if ((!($inventoryEntity.getItem_1(self.jf_itemInterface.getId_0())).defined)) {
                return False;
            }
            my $anyType = self.getRequestHashMap_0().get_1(self.jf_basicItemData.jf_IMAGE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($anyType)) {
                my $fileItem = $anyType;
                my $size = $fileItem.getSize_0();
                my $fileName = $fileItem.getName_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                if ((JR.same(self.isValid_2($fileName, $size), False))) {
                    return False;
                }
            }
            return True;
            CATCH { default {
                my $jcaughtN77570 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77570, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77570;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.put_4('Exception in validation', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77570);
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
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $command = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
        if (((!($command).defined) || ($command.compareTo_1($jsf_UpdateFileValidationView__UPDATEPRODUCT) != 0))) {
            return JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
        }
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation').new.jinit_BasicItemValidation_1(self.jf_itemInterface).validationInfo_0());
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
        my $fullCategory = (JR.s((JR.str(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($storeFrontInterface.getCurrentHostNamePath_0()))) ~ JR.s(self.jf_itemInterface.getCategory_0()));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Category: ') ~ JR.s($fullCategory)), self, 'validationInfo()');
        }
        {
            if ((!(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1(self.jf_itemInterface.getId_0())).defined)) {
                $stringBuffer.append_1('Item does not exist.<br>');
            }
            CATCH { default {
                my $jcaughtN79941 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79941, JR.c('org::allbinary::business::user::commerce::money::MoneyException'))) {
                    my $e = $jcaughtN79941;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Existing Item With MoneyException', self, 'validationInfo()');
            }
                } else {
                    JR.throw($jcaughtN79941);
                }
            } }
        }
        my $anyType = self.getRequestHashMap_0().get_1(self.jf_basicItemData.jf_IMAGE);
        if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($anyType)) {
            my $fileItem = $anyType;
            my $size = $fileItem.getSize_0();
            my $fileName = $fileItem.getName_0();
            my $fileItemFieldName = $fileItem.getFieldName_0();
            self.validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size);
        }
        return $stringBuffer.toString_0();
    }
    method isValid_2($fileName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINIMAGEFILESIZE)) {
            if (($size < $fileData.jf_MAXIMAGEFILESIZE)) {
                if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                    return False;
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('File Size To Large: ');
                    $stringBuffer.appendlong_1($size);
                    $stringBuffer.append_1('>');
                    $stringBuffer.appendint_1($fileData.jf_MAXIMAGEFILESIZE);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            self.processImageFiles_0();
        }
        return True;
    }
    method validationInfo_4($stringBuffer is copy, $fileName is copy, $fileItemFieldName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINIMAGEFILESIZE)) {
            if (($fileItemFieldName.compareTo_1(self.jf_basicItemData.jf_IMAGE) == 0)) {
                if (($size < $fileData.jf_MAXIMAGEFILESIZE)) {
                    if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                        $stringBuffer.append_1('FileName must be >');
                        $stringBuffer.appendint_1($fileData.jf_MINLEN);
                        $stringBuffer.append_1('and <');
                        $stringBuffer.appendint_1($fileData.jf_MAXLEN);
                        $stringBuffer.append_1('<br />');
                    }
                } else {
                    $stringBuffer.append_1('Image File Is Not The Right Size. ');
                    $stringBuffer.appendint_1($fileData.jf_MINIMAGEFILESIZE);
                    $stringBuffer.append_1('< > ');
                    $stringBuffer.appendint_1($fileData.jf_MAXIMAGEFILESIZE);
                    $stringBuffer.append_1('<br />');
                }
            }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::InventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::UpdateFileValidationView', views::admin::inventory::UpdateFileValidationView);

