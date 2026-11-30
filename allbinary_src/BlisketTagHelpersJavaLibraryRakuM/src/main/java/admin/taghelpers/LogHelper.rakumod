# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_LogHelper;

class admin::taghelpers::LogHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_LogHelper or admin::taghelpers::LogHelper.jclinit; }

    method jclinit() {
        return if $jci_LogHelper;
        $jci_LogHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_LogHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_LogHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_LogHelper();
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method drop_0() {
        {
            return JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').getInstance_0().getLogTableEntityInstance_0().dropTable_0();
            CATCH { default {
                my $jcaughtN71796 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71796, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71796;
            my $error = 'Failed to drop log table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71796);
                }
            } }
        }
    }
    method create_0() {
        {
            return JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').getInstance_0().getLogTableEntityInstance_0().createTable_0();
            CATCH { default {
                my $jcaughtN72084 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72084, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72084;
            my $error = 'Failed to create new log table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72084);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $logTableEntity = JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').getInstance_0().getLogTableEntityInstance_0();
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2($logTableEntity, $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN72357 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72357, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72357;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72357);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').getInstance_0().getLogTableEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN72885 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72885, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72885;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72885);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::LogHelper', admin::taghelpers::LogHelper);

