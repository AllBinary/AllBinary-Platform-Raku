# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::Table;
my $jci_PaymentHelper;

class admin::taghelpers::PaymentHelper is admin::taghelpers::Table {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_value is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_PaymentHelper or admin::taghelpers::PaymentHelper.jclinit; }

    method jclinit() {
        return if $jci_PaymentHelper;
        $jci_PaymentHelper = True;
        admin::taghelpers::Table.jclinit;
    }

    method initFields_PaymentHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Table_0();
        self.initFields_PaymentHelper();
        $!jf_request = $pageContext.getRequest_0();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_value = $!jf_request.getParameter_1('VALUE');
    }
    method insert_0() {
        {
            my $success = 'Successfully Added Payment';
            my $paymentEntity = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0();
            my $paymentInterface = JR.c('org::allbinary::business::user::commerce::money::payment::PaymentFactory').getInstance_1($!jf_request);
            $paymentEntity.add_2($!jf_weblisketSession.getUserName_0(), $paymentInterface);
            $paymentEntity.setDefault_2($!jf_weblisketSession.getUserName_0(), $paymentEntity.getLastId_1($!jf_weblisketSession.getUserName_0()));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'addPayment()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN89691 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89691, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89691;
            my $error = 'Failed to add Payment';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'addPayment()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN89691);
                }
            } }
        }
    }
    method select_0() {
        {
            my $success = 'Successfully Selected Payment';
            my $paymentEntity = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0();
            $paymentEntity.setDefault_2($!jf_weblisketSession.getUserName_0(), $!jf_value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'selectPayment()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN90327 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90327, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90327;
            my $error = 'Failed to select Payment';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'selectPayment()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN90327);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Successfully Removed Payment';
            my $paymentEntity = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0();
            $paymentEntity.remove_2($!jf_weblisketSession.getUserName_0(), $!jf_value);
            my $paymentInterface = $paymentEntity.getDefault_1($!jf_weblisketSession.getUserName_0());
            if ((!($paymentInterface).defined)) {
                $paymentEntity.setDefault_2($!jf_weblisketSession.getUserName_0(), $paymentEntity.getLastId_1($!jf_weblisketSession.getUserName_0()));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'removePayment()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN90829 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90829, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90829;
            my $error = 'Failed to remove Payment';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'removePayment()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN90829);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $paymentEntity = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0();
            my $success = $paymentEntity.dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN91518 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91518, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91518;
            my $error = 'Failed to drop Admin table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91518);
                }
            } }
        }
    }
    method create_0() {
        {
            my $paymentEntity = JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0();
            my $success = $paymentEntity.createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN91994 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91994, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91994;
            my $error = 'Failed to create user table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91994);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN92440 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92440, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92440;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN92440);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntityFactory').getInstance_0().getPaymentEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN92923 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92923, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92923;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN92923);
                }
            } }
        }
    }
    method update_0() {
        return self.jf_commonStrings.jf_NOT_IMPLEMENTED;
    }
}


JR.register('admin::taghelpers::PaymentHelper', admin::taghelpers::PaymentHelper);

