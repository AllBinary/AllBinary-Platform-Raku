# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_TransformInfoHelper;

class taghelpers::transform::info::TransformInfoHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_TransformInfoHelper or taghelpers::transform::info::TransformInfoHelper.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHelper;
        $jci_TransformInfoHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_TransformInfoHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_TransformInfoHelper();
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method drop_0() {
        {
            return JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().dropTable_0();
            CATCH { default {
                my $jcaughtN69889 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69889, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69889;
            my $error = 'Failed to drop view info table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69889);
                }
            } }
        }
    }
    method create_0() {
        {
            return JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().createTable_0();
            CATCH { default {
                my $jcaughtN70169 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70169, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70169;
            my $error = 'Failed to create view info table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70169);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN70434 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70434, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70434;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70434);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN70912 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70912, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70912;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70912);
                }
            } }
        }
    }
}


JR.register('taghelpers::transform::info::TransformInfoHelper', taghelpers::transform::info::TransformInfoHelper);

