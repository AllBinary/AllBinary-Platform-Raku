# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::admin::inventory::InventoryItemView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddFileValidationView;
my $jsf_AddFileValidationView__ADDPRODUCT = 'Add Product';
my $jsf_AddFileValidationView__NEXTSTEP = Any;

class views::admin::inventory::AddFileValidationView is views::admin::inventory::InventoryItemView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;

    submethod TWEAK() { $jci_AddFileValidationView or views::admin::inventory::AddFileValidationView.jclinit; }

    method jclinit() {
        return if $jci_AddFileValidationView;
        $jci_AddFileValidationView = True;
        views::admin::inventory::InventoryItemView.jclinit;
        $jsf_AddFileValidationView__NEXTSTEP = (JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_NEXT) ~ JR.s(' Step'));
    }
    method jsget_ADDPRODUCT() is rw { $jci_AddFileValidationView or views::admin::inventory::AddFileValidationView.jclinit; $jsf_AddFileValidationView__ADDPRODUCT }
    method jsget_NEXTSTEP() is rw { $jci_AddFileValidationView or views::admin::inventory::AddFileValidationView.jclinit; $jsf_AddFileValidationView__NEXTSTEP }

    method initFields_AddFileValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_AddFileValidationView_1($transformInfoInterface is copy) {
        self.jinit_InventoryItemView_1($transformInfoInterface);
        self.initFields_AddFileValidationView();
        self;
    }
    method isValid_0() {
        {
            my $command = self.getRequestHashMap_0().get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($command) || ((($command.compareTo_1($jsf_AddFileValidationView__ADDPRODUCT) != 0) && ($command.compareTo_1($jsf_AddFileValidationView__NEXTSTEP) != 0))))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Invalid AdminCommand: ');
                    $stringBuffer.append_1($command);
                    $stringBuffer.append_1(' must be: ');
                    $stringBuffer.append_1($jsf_AddFileValidationView__ADDPRODUCT);
                    $stringBuffer.append_1(' or ');
                    $stringBuffer.append_1($jsf_AddFileValidationView__NEXTSTEP);
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $basicItemValidation = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation').new.jinit_BasicItemValidation_1(self.jf_itemInterface);
            if ((JR.same($basicItemValidation.isValid_0(), False))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3($basicItemValidation.validationInfo_0(), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
            self.jf_itemInterface.setCategory_1((JR.s($storeFrontInterface.getCategoryPath_0()) ~ JR.s(self.jf_itemInterface.getCategory_0())));
            my $fullCategory = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()).append_1($storeFrontInterface.getCurrentHostNamePath_0()).append_1(self.jf_itemInterface.getCategory_0()).toString_0();
            my $categoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullCategory);
            if ((!$categoryFile.isDirectory_0())) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3((JR.s('Category Does Not Exist: ') ~ JR.s($fullCategory)), self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            if (((JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1(self.jf_itemInterface.getId_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Item Already Exists', self, self.jf_commonStrings.jf_IS_VALID);
                }
                return False;
            }
            my $imageFileItemObject = self.getRequestHashMap_0().get_1($!jf_basicItemData.jf_IMAGE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($imageFileItemObject)) {
                my $fileItem = $imageFileItemObject;
                my $fileName = $fileItem.getName_0();
                my $size = $fileItem.getSize_0();
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                if ((JR.same(self.isValid_2($fileName, $size), False))) {
                    return False;
                }
            }
            return True;
            CATCH { default {
                my $jcaughtN75549 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75549, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75549;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Exception in validation', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75549);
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
            if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($command) || ((($command.compareTo_1($jsf_AddFileValidationView__ADDPRODUCT) != 0) && ($command.compareTo_1($jsf_AddFileValidationView__NEXTSTEP) != 0))))) {
                return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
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
                $stringBuffer.append_1(' does not exist.<br />');
            }
            {
                if (((JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().getItem_1(self.jf_itemInterface.getId_0())).defined)) {
                    $stringBuffer.append_1('Id is already in use. Refresh the page for a valid id.<br/>');
                }
                CATCH { default {
                    my $jcaughtN78728 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN78728, JR.c('org::allbinary::business::user::commerce::money::MoneyException'))) {
                        my $e = $jcaughtN78728;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Existing Item With MoneyException', self, 'validationInfo()');
                }
                    } else {
                        JR.throw($jcaughtN78728);
                    }
                } }
            }
            my $anyType = self.getRequestHashMap_0().get_1($!jf_basicItemData.jf_IMAGE);
            if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($anyType)) {
                my $fileItem = $anyType;
                my $fileName = $fileItem.getName_0();
                my $fileItemFieldName = $fileItem.getFieldName_0();
                my $size = $fileItem.getSize_0();
                self.validationInfo_4($stringBuffer, $fileName, $fileItemFieldName, $size);
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN77779 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77779, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77779;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN77779);
                }
            } }
        }
    }
    method isValid_2($fileName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINIMAGEFILESIZE)) {
            if (($size < $fileData.jf_MAXIMAGEFILESIZE)) {
                if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                    return False;
                } else {
                    my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
                    my $extension = $pathData.getExtension_1($fileName);
                    my $uploadMedia = JR.c('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton').getInstance_0();
                    if (((!$uploadMedia.isWriterSupported_1($extension)) && (!$uploadMedia.isReaderSupported_1($extension)))) {
                        return False;
                    }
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
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('File Size To Small: ');
                $stringBuffer.appendlong_1($size);
                $stringBuffer.append_1('>');
                $stringBuffer.appendint_1($fileData.jf_MINIMAGEFILESIZE);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_commonStrings.jf_IS_VALID);
            }
            return False;
        }
        return True;
    }
    method validationInfo_4($stringBuffer is copy, $fileName is copy, $fileItemFieldName is copy, $size is copy) {
        my $fileData = JR.c('org::allbinary::logic::io::file::FileData').getInstance_0();
        if (($size > $fileData.jf_MINIMAGEFILESIZE)) {
            if (($fileItemFieldName.compareTo_1($!jf_basicItemData.jf_IMAGE) == 0)) {
                if (($size < $fileData.jf_MAXIMAGEFILESIZE)) {
                    if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($fileName, $fileData.jf_MINLEN, $fileData.jf_MAXLEN))) {
                        $stringBuffer.append_1('FileName must be >');
                        $stringBuffer.appendint_1($fileData.jf_MINLEN);
                        $stringBuffer.append_1(' and <');
                        $stringBuffer.appendint_1($fileData.jf_MAXLEN);
                        $stringBuffer.append_1('<br/>');
                    } else {
                        my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
                        my $extension = $pathData.getExtension_1($fileName);
                        my $uploadMedia = JR.c('org::allbinary::logic::communication::http::file::upload::media::UploadMediaSingleton').getInstance_0();
                        if (((!$uploadMedia.isWriterSupported_1($extension)) && (!$uploadMedia.isReaderSupported_1($extension)))) {
                            $stringBuffer.append_1('Image type: ');
                            $stringBuffer.append_1($extension);
                            $stringBuffer.append_1(' not supported.<br />');
                        }
                    }
                } else {
                    $stringBuffer.append_1('Image File Is To Large. ');
                    $stringBuffer.appendint_1($fileData.jf_MINIMAGEFILESIZE);
                    $stringBuffer.append_1(' < > ');
                    $stringBuffer.appendint_1($fileData.jf_MAXIMAGEFILESIZE);
                    $stringBuffer.append_1('<br/>');
                }
            }
        } else {
            $stringBuffer.append_1('Image File Is To Small. ');
            $stringBuffer.appendint_1($fileData.jf_MINIMAGEFILESIZE);
            $stringBuffer.append_1(' < > ');
            $stringBuffer.appendint_1($fileData.jf_MAXIMAGEFILESIZE);
            $stringBuffer.append_1('<br/>');
        }
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::inventory::InventoryItemView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::inventory::AddFileValidationView', views::admin::inventory::AddFileValidationView);

