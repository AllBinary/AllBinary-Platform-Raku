# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_WorkFlowHelper;

class admin::taghelpers::WorkFlowHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_WorkFlowHelper or admin::taghelpers::WorkFlowHelper.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowHelper;
        $jci_WorkFlowHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_WorkFlowHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WorkFlowHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_WorkFlowHelper();
        $!jf_hashMap = $hashMap;
        $!jf_pageContext = $pageContext;
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method drop_0() {
        {
            return JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().dropTable_0();
            CATCH { default {
                my $jcaughtN70006 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70006, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70006;
            my $error = 'Failed to drop view info table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70006);
                }
            } }
        }
    }
    method create_0() {
        {
            return JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().createTable_0();
            CATCH { default {
                my $jcaughtN70294 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70294, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70294;
            my $error = 'Failed to create workflow table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70294);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN70567 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70567, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70567;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70567);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN71053 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71053, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71053;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71053);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::WorkFlowHelper', admin::taghelpers::WorkFlowHelper);

