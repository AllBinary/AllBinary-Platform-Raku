# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_PaymentGatewayHelper;

class admin::taghelpers::PaymentGatewayHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_httpServletRequest is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayHelper or admin::taghelpers::PaymentGatewayHelper.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayHelper;
        $jci_PaymentGatewayHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_PaymentGatewayHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentGatewayHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_PaymentGatewayHelper();
        {
            $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
            $!jf_httpServletRequest = $pageContext.getRequest_0();
            $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
            CATCH { default {
                my $jcaughtN71301 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71301, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71301;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PAYMENTERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71301);
                }
            } }
        }
        self;
    }
    method insert_0() {
        {
            my $paymentGatewayInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory').new.jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($!jf_httpServletRequest);
            $paymentGatewayInterface.setStoreName_1($!jf_weblisketSession.getStoreName_0());
            JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().add_1($paymentGatewayInterface);
            my $success = 'Successfully Added New Payment Gateway';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return (JR.s($success) ~ JR.s('<br/>'));
            CATCH { default {
                my $jcaughtN71704 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71704, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71704;
            my $error = 'Failed to add';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'add()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br>'));
                } else {
                    JR.throw($jcaughtN71704);
                }
            } }
        }
    }
    method update_0() {
        {
            my $paymentGatewayInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory').new.jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($!jf_httpServletRequest);
            $paymentGatewayInterface.setStoreName_1($!jf_weblisketSession.getStoreName_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Gateway Name: ');
                $stringBuffer.append_1($paymentGatewayInterface.getName_0());
                $stringBuffer.append_1(' HashMap=');
                $stringBuffer.append_1($paymentGatewayInterface.toHashMap_1(True).toString_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'update()');
            }
            JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().update_1($paymentGatewayInterface);
            my $success = 'Successfully Updated Payment Gateway information';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return (JR.s($success) ~ JR.s('<br/>'));
            CATCH { default {
                my $jcaughtN72278 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72278, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72278;
            my $error = 'Failed to update payment gateway information';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br/>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br/>'));
                } else {
                    JR.throw($jcaughtN72278);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $paymentGatewayInterface = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterfaceFactory').new.jinit_PaymentGatewayInterfaceFactory_0().getInstance_1($!jf_httpServletRequest);
            $paymentGatewayInterface.setStoreName_1($!jf_weblisketSession.getStoreName_0());
            my $storeName = $paymentGatewayInterface.getStoreName_0();
            my $gatewayName = $paymentGatewayInterface.getName_0();
            JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().remove_2($storeName, JR.c('org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil').getInstance_0().get_1($gatewayName));
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Successfully Removed payment gateway where store name=');
            $stringBuffer.append_1($storeName);
            $stringBuffer.append_1(' and gateway name=');
            $stringBuffer.append_1($gatewayName);
            my $success = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return (JR.s($success) ~ JR.s('<br/>'));
            CATCH { default {
                my $jcaughtN73149 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73149, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73149;
            my $error = 'Failed to remove payment gateway from table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'remove()', $e);
            }
            return (JR.s((JR.s((JR.s((JR.s($error) ~ JR.s('<br/>'))) ~ JR.s('Exception: '))) ~ JR.str($e))) ~ JR.s('<br>'));
                } else {
                    JR.throw($jcaughtN73149);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN74011 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74011, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74011;
            my $error = 'Failed to drop payment transaction result table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74011);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74444 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74444, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74444;
            my $error = 'Failed to create payment transaction result table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74444);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN74847 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74847, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74847;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74847);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory').getInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN75325 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75325, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75325;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75325);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PaymentGatewayHelper', admin::taghelpers::PaymentGatewayHelper);

