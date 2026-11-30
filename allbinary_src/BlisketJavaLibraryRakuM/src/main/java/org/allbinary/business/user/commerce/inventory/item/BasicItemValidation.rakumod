# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::validate::Validation;
my $jci_BasicItemValidation;

class org::allbinary::business::user::commerce::inventory::item::BasicItemValidation is org::allbinary::logic::control::validate::Validation {
    has $.jf_logUtil is rw = Any;
    has $.jf_MAXWEIGHT is rw = 0;
    has $.jf_MAXPRICE is rw = 0;
    has $.jf_itemInterface is rw = Any;

    submethod TWEAK() { $jci_BasicItemValidation or org::allbinary::business::user::commerce::inventory::item::BasicItemValidation.jclinit; }

    method jclinit() {
        return if $jci_BasicItemValidation;
        $jci_BasicItemValidation = True;
        org::allbinary::logic::control::validate::Validation.jclinit;
    }

    method initFields_BasicItemValidation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_MAXWEIGHT = 14;
        $!jf_MAXPRICE = 14;
        self;
    }
    method jinit_BasicItemValidation_1($itemInterface is copy) {
        self.jinit_Validation_0();
        self.initFields_BasicItemValidation();
        $!jf_itemInterface = $itemInterface;
        self;
    }
    method isValid_0() {
        {
            if ((((!($!jf_itemInterface.getId_0()).defined) || ($!jf_itemInterface.getId_0().length_0() < 1)) || ($!jf_itemInterface.getId_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if (((($!jf_itemInterface.getId_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getId_0())))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getNumber_0()).defined) || ($!jf_itemInterface.getNumber_0().length_0() < 1)) || ($!jf_itemInterface.getNumber_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if (((($!jf_itemInterface.getNumber_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getNumber_0())))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getInBaskets_0()).defined) || ($!jf_itemInterface.getInBaskets_0().length_0() < 1)) || ($!jf_itemInterface.getInBaskets_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if (((($!jf_itemInterface.getInBaskets_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getInBaskets_0())))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getWeight_0()).defined) || ($!jf_itemInterface.getWeight_0().length_0() < 1)) || ($!jf_itemInterface.getWeight_0().length_0() > $!jf_MAXWEIGHT))) {
                return False;
            }
            if (((($!jf_itemInterface.getWeight_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getWeight_0())))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getEnabled_0()).defined) || ($!jf_itemInterface.getEnabled_0().length_0() < 1)) || ($!jf_itemInterface.getEnabled_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getNewOrUsed_0()).defined) || ($!jf_itemInterface.getNewOrUsed_0().length_0() < 1)) || ($!jf_itemInterface.getNewOrUsed_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getSummary_0()).defined) || ($!jf_itemInterface.getSummary_0().length_0() < 1)) || ($!jf_itemInterface.getSummary_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getDescription_0()).defined) || ($!jf_itemInterface.getDescription_0().length_0() < 1)) || ($!jf_itemInterface.getDescription_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getKeywords_0()).defined) || ($!jf_itemInterface.getKeywords_0().length_0() < 1)) || ($!jf_itemInterface.getKeywords_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getCategory_0()).defined) || ($!jf_itemInterface.getCategory_0().length_0() < 1)) || ($!jf_itemInterface.getCategory_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getType_0()).defined) || ($!jf_itemInterface.getType_0().length_0() < 1)) || ($!jf_itemInterface.getType_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                return False;
            }
            if (((!($!jf_itemInterface.getPrice_0()).defined) || (!$!jf_itemInterface.getPrice_0().isValid_0()))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getCustoms_0()).defined) || ($!jf_itemInterface.getCustoms_0().length_0() < 1)) || ($!jf_itemInterface.getCustoms_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getDownloads_0()).defined) || ($!jf_itemInterface.getDownloads_0().length_0() < 1)) || ($!jf_itemInterface.getDownloads_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getGroups_0()).defined) || ($!jf_itemInterface.getGroups_0().length_0() < 1)) || ($!jf_itemInterface.getGroups_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getOptions_0()).defined) || ($!jf_itemInterface.getOptions_0().length_0() < 1)) || ($!jf_itemInterface.getOptions_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getPermissions_0()).defined) || ($!jf_itemInterface.getPermissions_0().length_0() < 1)) || ($!jf_itemInterface.getPermissions_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            if ((((!($!jf_itemInterface.getSpecials_0()).defined) || ($!jf_itemInterface.getSpecials_0().length_0() < 1)) || ($!jf_itemInterface.getSpecials_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                return False;
            }
            return True;
            CATCH { default {
                my $jcaughtN70084 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70084, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70084;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70084);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((((!($!jf_itemInterface.getId_0()).defined) || ($!jf_itemInterface.getId_0().length_0() < 1)) || ($!jf_itemInterface.getId_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Id is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if (((($!jf_itemInterface.getId_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getId_0())))) {
                $stringBuffer.append_1('Id is invalid. Must be > 0.<br />');
            }
            if ((((!($!jf_itemInterface.getNumber_0()).defined) || ($!jf_itemInterface.getNumber_0().length_0() < 1)) || ($!jf_itemInterface.getNumber_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Number of items is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if (((($!jf_itemInterface.getNumber_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getNumber_0())))) {
                $stringBuffer.append_1('Number of items value is not a valid number.<br />');
            }
            if ((((!($!jf_itemInterface.getInBaskets_0()).defined) || ($!jf_itemInterface.getInBaskets_0().length_0() < 1)) || ($!jf_itemInterface.getInBaskets_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Number in baskets is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if (((($!jf_itemInterface.getInBaskets_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getInBaskets_0())))) {
                $stringBuffer.append_1('In Baskets value is not a valid number.<br />');
            }
            if ((((!($!jf_itemInterface.getWeight_0()).defined) || ($!jf_itemInterface.getWeight_0().length_0() < 1)) || ($!jf_itemInterface.getWeight_0().length_0() > $!jf_MAXWEIGHT))) {
                $stringBuffer.append_1((JR.s((JR.s('Weight value is invalid. Must be < ') ~ JR.str($!jf_MAXWEIGHT))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if (((($!jf_itemInterface.getWeight_0()).defined) && (!$stringValidationUtil.isNumber_1($!jf_itemInterface.getWeight_0())))) {
                $stringBuffer.append_1('Weight value is not a valid number.<br />');
            }
            if ((((!($!jf_itemInterface.getEnabled_0()).defined) || ($!jf_itemInterface.getEnabled_0().length_0() < 1)) || ($!jf_itemInterface.getEnabled_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('For Sale value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getNewOrUsed_0()).defined) || ($!jf_itemInterface.getNewOrUsed_0().length_0() < 1)) || ($!jf_itemInterface.getNewOrUsed_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('New Or Used value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getSummary_0()).defined) || ($!jf_itemInterface.getSummary_0().length_0() < 1)) || ($!jf_itemInterface.getSummary_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('Summary value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getDescription_0()).defined) || ($!jf_itemInterface.getDescription_0().length_0() < 1)) || ($!jf_itemInterface.getDescription_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) {
                $stringBuffer.append_1((JR.s((JR.s('Description value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXBLOB))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getKeywords_0()).defined) || ($!jf_itemInterface.getKeywords_0().length_0() < 1)) || ($!jf_itemInterface.getKeywords_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('Keywords value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getCategory_0()).defined) || ($!jf_itemInterface.getCategory_0().length_0() < 1)) || ($!jf_itemInterface.getCategory_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('Category value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if ((((!($!jf_itemInterface.getType_0()).defined) || ($!jf_itemInterface.getType_0().length_0() < 1)) || ($!jf_itemInterface.getType_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) {
                $stringBuffer.append_1((JR.s((JR.s('Type value is invalid. Must be < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXSTRING))) ~ JR.s(' and > 0 characters long.<br />')));
            }
            if (((!($!jf_itemInterface.getPrice_0()).defined) || (!$!jf_itemInterface.getPrice_0().isValid_0()))) {
                $stringBuffer.append_1((JR.s((JR.s('Price value is invalid. Must be < ') ~ JR.str($!jf_MAXPRICE))) ~ JR.s(' and > 0 in length.<br />')));
            }
            if ((((!($!jf_itemInterface.getCustoms_0()).defined) || ($!jf_itemInterface.getCustoms_0().length_0() < 1)) || ($!jf_itemInterface.getCustoms_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Custom items value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if ((((!($!jf_itemInterface.getDownloads_0()).defined) || ($!jf_itemInterface.getDownloads_0().length_0() < 1)) || ($!jf_itemInterface.getDownloads_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Downloadable item value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if ((((!($!jf_itemInterface.getGroups_0()).defined) || ($!jf_itemInterface.getGroups_0().length_0() < 1)) || ($!jf_itemInterface.getGroups_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Group item value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if ((((!($!jf_itemInterface.getOptions_0()).defined) || ($!jf_itemInterface.getOptions_0().length_0() < 1)) || ($!jf_itemInterface.getOptions_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Option item value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if ((((!($!jf_itemInterface.getPermissions_0()).defined) || ($!jf_itemInterface.getPermissions_0().length_0() < 1)) || ($!jf_itemInterface.getPermissions_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Permission item value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            if ((((!($!jf_itemInterface.getSpecials_0()).defined) || ($!jf_itemInterface.getSpecials_0().length_0() < 1)) || ($!jf_itemInterface.getSpecials_0().length_0() > JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) {
                $stringBuffer.append_1((JR.s((JR.s('Special item value is invalid. Must be number < ') ~ JR.str(JR.c('org::allbinary::logic::communication::sql::AbSqlData').jsget_MAXNUM))) ~ JR.s(' and > 0 digits.<br />')));
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN73471 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73471, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73471;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN73471);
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


JR.register('org::allbinary::business::user::commerce::inventory::item::BasicItemValidation', org::allbinary::business::user::commerce::inventory::item::BasicItemValidation);

