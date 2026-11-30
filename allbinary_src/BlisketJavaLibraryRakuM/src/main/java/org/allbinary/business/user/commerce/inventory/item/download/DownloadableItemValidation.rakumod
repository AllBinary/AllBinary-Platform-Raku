# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
my $jci_DownloadableItemValidation;

class org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation is org::allbinary::logic::control::validate::Validation {
    has $.jf_logUtil is rw = Any;
    has $.jf_downloadableItem is rw = Any;

    submethod TWEAK() { $jci_DownloadableItemValidation or org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation.jclinit; }

    method jclinit() {
        return if $jci_DownloadableItemValidation;
        $jci_DownloadableItemValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_DownloadableItemValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DownloadableItemValidation_1($downloadableItem is copy) {
        self.jinit_Validation_0();
        self.initFields_DownloadableItemValidation();
        $!jf_downloadableItem = $downloadableItem;
        self;
    }
    method isValid_0() {
        {
            if ((((!($!jf_downloadableItem.getId_0()).defined) || ($!jf_downloadableItem.getId_0().length_0() < 1)) || ($!jf_downloadableItem.getId_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if (((($!jf_downloadableItem.getId_0()).defined) && (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_downloadableItem.getId_0())))) {
                return False;
            }
            if ((((!($!jf_downloadableItem.getSystem_0()).defined) || ($!jf_downloadableItem.getSystem_0().length_0() < 1)) || ($!jf_downloadableItem.getSystem_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_downloadableItem.getPlatform_0()).defined) || ($!jf_downloadableItem.getPlatform_0().length_0() < 1)) || ($!jf_downloadableItem.getPlatform_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_downloadableItem.getSpecialName_0()).defined) || ($!jf_downloadableItem.getSpecialName_0().length_0() < 0)) || ($!jf_downloadableItem.getSpecialName_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_downloadableItem.getVersion_0()).defined) || ($!jf_downloadableItem.getVersion_0().length_0() < 1)) || ($!jf_downloadableItem.getVersion_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_downloadableItem.getChanges_0()).defined) || ($!jf_downloadableItem.getChanges_0().length_0() < 1)) || ($!jf_downloadableItem.getChanges_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                return False;
            }
            if ((!($!jf_downloadableItem.getSize_0()).defined)) {
                return False;
            } else {
                my $size = $!jf_downloadableItem.getSize_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    return False;
                }
            }
            if ((!($!jf_downloadableItem.getValidTime_0()).defined)) {
                return False;
            } else {
                my $size = $!jf_downloadableItem.getValidTime_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    return False;
                }
            }
            if ((!($!jf_downloadableItem.getRetries_0()).defined)) {
                return False;
            } else {
                my $size = $!jf_downloadableItem.getRetries_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    return False;
                }
            }
            return True;
            CATCH { default {
                my $jcaughtN69765 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69765, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69765;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN69765);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((((!($!jf_downloadableItem.getId_0()).defined) || ($!jf_downloadableItem.getId_0().length_0() < 1)) || ($!jf_downloadableItem.getId_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1('Id is invalid. Must be number < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM);
                $stringBuffer.append_1(' and > 0 digits.<br/>');
            }
            if (((($!jf_downloadableItem.getId_0()).defined) && (!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($!jf_downloadableItem.getId_0())))) {
                $stringBuffer.append_1('Id is invalid. Must be > 0.<br/>');
            }
            if ((((!($!jf_downloadableItem.getSystem_0()).defined) || ($!jf_downloadableItem.getSystem_0().length_0() < 1)) || ($!jf_downloadableItem.getSystem_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1('System value is invalid. Must be < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING);
                $stringBuffer.append_1(' and > 0 characters long.<br/>');
            }
            if ((((!($!jf_downloadableItem.getPlatform_0()).defined) || ($!jf_downloadableItem.getPlatform_0().length_0() < 1)) || ($!jf_downloadableItem.getPlatform_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1('Platform value is invalid. Must be < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING);
                $stringBuffer.append_1(' and > 0 characters long.<br/>');
            }
            if ((((!($!jf_downloadableItem.getSpecialName_0()).defined) || ($!jf_downloadableItem.getSpecialName_0().length_0() < 0)) || ($!jf_downloadableItem.getSpecialName_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1('Special Name value is invalid. Must be < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING);
                $stringBuffer.append_1(' and > 0 characters long.<br/>');
            }
            if ((((!($!jf_downloadableItem.getVersion_0()).defined) || ($!jf_downloadableItem.getVersion_0().length_0() < 1)) || ($!jf_downloadableItem.getVersion_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1('Version value is invalid. Must be < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING);
                $stringBuffer.append_1(' and > 0 characters long.<br/>');
            }
            if ((((!($!jf_downloadableItem.getChanges_0()).defined) || ($!jf_downloadableItem.getChanges_0().length_0() < 0)) || ($!jf_downloadableItem.getChanges_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1('Changes value is invalid. Must be < ');
                $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB);
                $stringBuffer.append_1(' and >= 0 characters long.<br/>');
            }
            if ((!($!jf_downloadableItem.getSize_0()).defined)) {
                $stringBuffer.append_1('File Size is null');
            } else {
                my $size = $!jf_downloadableItem.getSize_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    $stringBuffer.append_1('File Size is invalid. Must be number < ');
                    $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM);
                    $stringBuffer.append_1(' and > 0 digits.<br/>');
                }
            }
            if ((!($!jf_downloadableItem.getValidTime_0()).defined)) {
                $stringBuffer.append_1('Valid Time is null');
            } else {
                my $size = $!jf_downloadableItem.getValidTime_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    $stringBuffer.append_1('Valid Time is invalid. Must be number < ');
                    $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM);
                    $stringBuffer.append_1(' and > 0 digits.<br/>');
                }
            }
            if ((!($!jf_downloadableItem.getRetries_0()).defined)) {
                $stringBuffer.append_1('Retries is null');
            } else {
                my $size = $!jf_downloadableItem.getRetries_0().toString_0();
                if ((($size.length_0() < 1) || ($size.length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                    $stringBuffer.append_1('Retries is invalid. Must be number < ');
                    $stringBuffer.appendint_1(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM);
                    $stringBuffer.append_1(' and > 0 digits.<br/>');
                }
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71680 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71680, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71680;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71680);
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
}


JR.register('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation', org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemValidation);

