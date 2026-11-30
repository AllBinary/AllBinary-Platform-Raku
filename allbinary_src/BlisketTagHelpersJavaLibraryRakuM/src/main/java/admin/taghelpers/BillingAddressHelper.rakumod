# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::Table;
my $jci_BillingAddressHelper;

class admin::taghelpers::BillingAddressHelper is admin::taghelpers::Table {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_userName is rw = Any;
    has $.jf_streetAddress is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_BillingAddressHelper or admin::taghelpers::BillingAddressHelper.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressHelper;
        $jci_BillingAddressHelper = True;
        admin::taghelpers::Table.jclinit;
    }

    method initFields_BillingAddressHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        self;
    }
    method jinit_BillingAddressHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Table_0();
        self.initFields_BillingAddressHelper();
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
            my $success = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1($!jf_stringUtil.jf_EMPTY_STRING).drop_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN90571 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90571, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90571;
            my $error = 'Failed to drop Admin table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN90571);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1($!jf_stringUtil.jf_EMPTY_STRING).createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN91022 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91022, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91022;
            my $error = 'Failed to create user table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91022);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $billingAddressesEntity = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2($billingAddressesEntity, $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN91443 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91443, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91443;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91443);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN91986 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91986, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91986;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91986);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $success = 'Successfully Added Billing Address';
            JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).add_1($!jf_streetAddress);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'add()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN92476 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92476, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92476;
            my $error = 'Failed to add Billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'add()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN92476);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Successfully Updated Billing Address';
            JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).update_1($!jf_streetAddress);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3('Successfull update of a user Billing Address table', self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN92931 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92931, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92931;
            my $error = 'Failed update of a User Billing Address Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN92931);
                }
            } }
        }
    }
    method setToShippingAddress_0() {
        {
            my $shippingAddressesEntityFactory = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').getInstance_0();
            my $streetAddress = $shippingAddressesEntityFactory.getInstance_1($!jf_weblisketSession.getUserName_0()).getDefault_0();
            if ((($streetAddress).defined)) {
                $shippingAddressesEntityFactory.getInstance_1($!jf_weblisketSession.getUserName_0()).add_1($streetAddress);
            } else {
                return 'No Shipping Address';
            }
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            CATCH { default {
                my $jcaughtN93382 = JR.caught($_);
                if (JR.instanceOf($jcaughtN93382, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN93382;
            my $error = 'Failed to Set Billing address to Shipping Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setToShippingAddress()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN93382);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Successfully Removed Billing Address';
            JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).remove_1($!jf_streetAddress.getId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN93866 = JR.caught($_);
                if (JR.instanceOf($jcaughtN93866, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN93866;
            my $error = 'Failed to remove Billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN93866);
                }
            } }
        }
    }
    method set_0() {
        {
            my $success = 'Successfully Set Billing Address';
            JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').getInstance_0().getInstance_1($!jf_weblisketSession.getUserName_0()).setDefault_1($!jf_streetAddress.getId_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'set()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN94344 = JR.caught($_);
                if (JR.instanceOf($jcaughtN94344, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN94344;
            my $error = 'Failed to set billing Address';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'set()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN94344);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BillingAddressHelper', admin::taghelpers::BillingAddressHelper);

