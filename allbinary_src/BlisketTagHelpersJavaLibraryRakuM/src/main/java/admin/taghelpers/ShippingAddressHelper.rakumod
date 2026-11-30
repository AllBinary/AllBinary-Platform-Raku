# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_ShippingAddressHelper;

class admin::taghelpers::ShippingAddressHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_streetAddress is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressHelper or admin::taghelpers::ShippingAddressHelper.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressHelper;
        $jci_ShippingAddressHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_ShippingAddressHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self;
    }
    method jinit_ShippingAddressHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_ShippingAddressHelper();
        $!jf_request = $pageContext.getRequest_0();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self.getAddressForm_0();
        self;
    }
    method getAddressForm_0() {
        $!jf_userName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        if ((!($!jf_userName).defined)) {
            $!jf_userName = $!jf_request.getParameter_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_REMOVABLEUSERNAME);
        }
        $!jf_streetAddress = JR.c('org::allbinary::business::user::address::StreetAddress').new.jinit_StreetAddress_1($!jf_request);
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1($!jf_stringUtil.jf_EMPTY_STRING).drop_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN73899 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73899, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73899;
            my $error = 'Failed to drop Admin table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73899);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1($!jf_stringUtil.jf_EMPTY_STRING).createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74350 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74350, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74350;
            my $error = 'Failed to create user table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74350);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN74771 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74771, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74771;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74771);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN75269 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75269, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75269;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75269);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $success = 'Successfully Added Shipping Address';
            JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).add_1($!jf_streetAddress);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75759 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75759, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75759;
            my $error = 'Failed to add Shipping streetAddress';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75759);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Successfully Updated Shipping Address';
            JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).update_1($!jf_streetAddress);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfull update of a Users Shipping Address table', self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76214 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76214, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76214;
            my $error = 'Failed update of a Users Shipping Address Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76214);
                }
            } }
        }
    }
    method setToBillingAddress_0() {
        {
            my $streetAddress = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).getDefault_0();
            if ((($streetAddress).defined)) {
                JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).add_1($streetAddress);
            } else {
                return 'No Billing Address';
            }
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            CATCH { default {
                my $jcaughtN76665 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76665, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76665;
            my $error = 'Failed Setting Shipping address to Billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setToBillingAddress()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76665);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Successfully Removed Shipping Address';
            JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).remove_1($!jf_streetAddress.getId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'remove()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN77122 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77122, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77122;
            my $error = 'Failed to remove Shipping Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'remove()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN77122);
                }
            } }
        }
    }
    method set_0() {
        {
            my $success = 'Successfully Set Shipping Address';
            JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).setDefault_1($!jf_streetAddress.getId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'set()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN77600 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77600, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77600;
            my $error = 'Failed to set Shipping Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'set()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN77600);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::ShippingAddressHelper', admin::taghelpers::ShippingAddressHelper);

