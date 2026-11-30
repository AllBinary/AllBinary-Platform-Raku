# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_InitHelper;

class admin::taghelpers::InitHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InitHelper or admin::taghelpers::InitHelper.jclinit; }

    method jclinit() {
        return if $jci_InitHelper;
        $jci_InitHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_InitHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InitHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_InitHelper();
        self;
    }
    method drop_0() {
        {
            if (JR.c('org::allbinary::business::init::InitInfoEntity').new.jinit_InitInfoEntity_0().dropTable_0()) {
                return 'Table Dropped Successfully';
            } else {
                return 'Failed To Drop Table';
            }
            CATCH { default {
                my $jcaughtN70741 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70741, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70741;
            my $error = 'Failed to drop log table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70741);
                }
            } }
        }
    }
    method create_0() {
        {
            return JR.c('org::allbinary::business::init::InitInfoEntity').new.jinit_InitInfoEntity_0().createTable_0();
            CATCH { default {
                my $jcaughtN71033 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71033, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71033;
            my $error = 'Failed to create new log table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71033);
                }
            } }
        }
    }
    method view_0() {
        {
            my $success = 'Fix Me';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'view()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71294 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71294, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71294;
            my $error = 'Failed to view Log table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71294);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = 'Fix Me';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN71681 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71681, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71681;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71681);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = 'Fix Me';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN72099 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72099, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72099;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72099);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::InitHelper', admin::taghelpers::InitHelper);

