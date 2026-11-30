# Generated Code Do Not Modify
# package views.admin.inventory.download
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::download::DownloadableInventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_UpdateFileValidationView;

class views::admin::inventory::download::UpdateFileValidationView is views::admin::inventory::download::DownloadableInventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_UpdateFileValidationView or views::admin::inventory::download::UpdateFileValidationView.jclinit; }

    method jclinit() {
        return if $jci_UpdateFileValidationView;
        $jci_UpdateFileValidationView = True;
        views::admin::inventory::download::DownloadableInventoryItemView.jclinit;
    }

    method initFields_UpdateFileValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_UpdateFileValidationView_1($transformInfoInterface is copy) {
        self.jinit_DownloadableInventoryItemView_1($transformInfoInterface);
        self.initFields_UpdateFileValidationView();
        self;
    }
    method isValid_0() {
        {
            my $command = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($command) || ($command.compareTo_1($!jf_commonStrings.jf_UPDATE) != 0))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Invalid AdminCommand=') ~ JR.s($command)), self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            {
                my $inventoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
                self.jf_itemInterface = $inventoryEntity.getItem_1(self.jf_id);
                CATCH { default {
                    my $jcaughtN78173 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN78173, JR.c('org::allbinary::business::user::commerce::money::MoneyException'))) {
                        my $e = $jcaughtN78173;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.put_4('Existing Item With MoneyException', self, $!jf_commonStrings.jf_IS_VALID, $e);
                }
                    } else {
                        JR.throw($jcaughtN78173);
                    }
                } }
            }
            if ((!(self.jf_itemInterface).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Item Does Not Exist', self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if ((JR.same(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation').new.jinit_BasicItemValidation_1(self.jf_itemInterface).isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('BasicItem is not valid', self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
            my $fullCategory = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1(self.jf_itemInterface.getCategory_0()).toString_0();
            my $categoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullCategory);
            if ((!$categoryFile.isDirectory_0())) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Category Does Not Exist: ') ~ JR.s($fullCategory)), self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $downloadableFileObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($downloadableFileObject)) {
                my $fileItem = $downloadableFileObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                if ((JR.same(self.isValid_2($fileName, $size), False))) {
                    return False;
                } else {
                    self.processFile_1($fileItem);
                    self.getRequestHashMap_0().put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SIZE, JR.c('java::lang::Long').toString_1($size));
                }
            } else {
                self.getRequestHashMap_0().remove_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE);
            }
            my $licenseFileObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($licenseFileObject)) {
                my $fileItem = $licenseFileObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                if ((JR.same(self.isValid_2($fileName, $size), False))) {
                } else {
                    self.processFile_1($fileItem);
                }
            } else {
                self.getRequestHashMap_0().remove_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE);
            }
            my $extraFilesObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_EXTRA_FILES);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($extraFilesObject)) {
                my $fileItem = $extraFilesObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                if ((JR.same(self.isValid_2($fileName, $size), False))) {
                } else {
                    self.processFile_1($fileItem);
                    self.unzip_1($fileItem);
                }
            } else {
                self.getRequestHashMap_0().remove_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_EXTRA_FILES);
            }
            my $hashMap = self.getRequestHashMap_0();
            $hashMap.put_2(self.jf_basicItemData.jf_ID, self.jf_itemInterface.getId_0());
            my $licenseObject = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE);
            if ((($licenseObject).defined)) {
                $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE, ($licenseObject).getName_0());
            } else {
                $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            }
            my $fileObject = $hashMap.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE);
            if ((($fileObject).defined)) {
                $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE, ($fileObject).getName_0());
            } else {
                $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            }
            self.jf_downloadableItem = JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem').new.jinit_DownloadableItem_1($hashMap);
            my $downloadableItemValidation = JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation').new.jinit_DownloadableItemValidation_1(self.jf_downloadableItem);
            if ((JR.same($downloadableItemValidation.isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('DownloadableItem is not valid', self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN77843 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77843, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77843;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Exception in validation', self, $!jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN77843);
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
            my $command = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($command) || ($command.compareTo_1($!jf_commonStrings.jf_UPDATE) != 0))) {
                return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            }
            if ((!(self.jf_itemInterface).defined)) {
                my $ITEM_NOT_FOUND = 'Item Does Not Exist';
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3($ITEM_NOT_FOUND, self, 'validationInfo()');
                }
                return $ITEM_NOT_FOUND;
            }
            my $basicItemValidation = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation').new.jinit_BasicItemValidation_1(self.jf_itemInterface);
            if ((JR.same($basicItemValidation.isValid_0(), False))) {
                $stringBuffer.append_1($basicItemValidation.validationInfo_0());
                $stringBuffer.append_1('<br/>');
            }
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
            my $fullCategory = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1(self.jf_itemInterface.getCategory_0()).toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Category: ') ~ JR.s($fullCategory)), self, 'validationInfo()');
            }
            my $categoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullCategory);
            if ((!$categoryFile.isDirectory_0())) {
                $stringBuffer.append_1('Category ');
                $stringBuffer.append_1(self.jf_itemInterface.getCategory_0());
                $stringBuffer.append_1(' does not exist.');
                $stringBuffer.append_1('<br />');
            }
            my $downloadableFileObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($downloadableFileObject)) {
                my $fileItem = $downloadableFileObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                self.validationInfo_3($stringBuffer, $fileName, $size);
            } else {
                $stringBuffer.append_1('Download File Missing');
                $stringBuffer.append_1('<br/>');
            }
            my $licenseFileObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($licenseFileObject)) {
                my $fileItem = $licenseFileObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                self.validationInfo_3($stringBuffer, $fileName, $size);
            } else {
            }
            my $extraFilesObject = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_EXTRA_FILES);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($extraFilesObject)) {
                my $fileItem = $extraFilesObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                self.validationInfo_3($stringBuffer, $fileName, $size);
            } else {
            }
            if (((self.jf_downloadableItem).defined)) {
                my $downloadableItemValidation = JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation').new.jinit_DownloadableItemValidation_1(self.jf_downloadableItem);
                if ((JR.same($downloadableItemValidation.isValid_0(), False))) {
                    my $log = $downloadableItemValidation.validationInfo_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        $!jf_logUtil.putF_3($log, self, $!jf_commonStrings.jf_IS_VALID);
                    }
                    $stringBuffer.append_1($log);
                    $stringBuffer.append_1('<br/>');
                }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN81749 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81749, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81749;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN81749);
                }
            } }
        }
    }
    method isValid_2($fileName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINDOWNLOADABLEFILESIZE)) {
            if (($size < $fileData.jf_MAXDOWNLOADABLEFILESIZE)) {
                if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('File name is not valid: ');
                        $stringBuffer.append_1($fileName);
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_IS_VALID);
                    }
                    return False;
                } else {
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('File Size To Large: ');
                    $stringBuffer.appendlong_1($size);
                    $stringBuffer.append_1('>');
                    $stringBuffer.appendint_1($fileData.jf_MAXDOWNLOADABLEFILESIZE);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('File Size To Small: ');
                $stringBuffer.appendlong_1($size);
                $stringBuffer.append_1('>');
                $stringBuffer.appendint_1($fileData.jf_MINDOWNLOADABLEFILESIZE);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_IS_VALID);
            }
            return False;
        }
        return True;
    }
    method validationInfo_3($stringBuffer is copy, $fileName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINDOWNLOADABLEFILESIZE)) {
            if (($size < $fileData.jf_MAXDOWNLOADABLEFILESIZE)) {
                if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                    $stringBuffer.append_1('File Name must be more than ');
                    $stringBuffer.appendint_1($fileData.jf_MINLEN);
                    $stringBuffer.append_1(' and less than ');
                    $stringBuffer.appendint_1($fileData.jf_MAXLEN);
                    $stringBuffer.append_1(' characters in length: ');
                    $stringBuffer.append_1($fileName);
                    $stringBuffer.append_1('<br/>');
                } else {
                }
            } else {
                $stringBuffer.append_1('File Is Not The Right Size. ');
                $stringBuffer.appendint_1($fileData.jf_MINDOWNLOADABLEFILESIZE);
                $stringBuffer.append_1('< >');
                $stringBuffer.appendint_1($fileData.jf_MAXDOWNLOADABLEFILESIZE);
                $stringBuffer.append_1('<br/>');
            }
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::download::DownloadableInventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::download::UpdateFileValidationView', views::admin::inventory::download::UpdateFileValidationView);

