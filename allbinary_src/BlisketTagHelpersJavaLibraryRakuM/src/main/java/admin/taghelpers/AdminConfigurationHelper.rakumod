# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_AdminConfigurationHelper;

class admin::taghelpers::AdminConfigurationHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AdminConfigurationHelper or admin::taghelpers::AdminConfigurationHelper.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationHelper;
        $jci_AdminConfigurationHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_AdminConfigurationHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdminConfigurationHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_AdminConfigurationHelper();
        self;
    }
    method create_0() {
        {
            my $success = 'No Imp';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN68289 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68289, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68289;
            my $error = 'Failed to create table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN68289);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = 'No Imp';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN68672 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68672, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68672;
            my $error = 'Failed to drop table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN68672);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'No Imp';
            return $success;
            CATCH { default {
                my $jcaughtN69085 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69085, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69085;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69085);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN69365 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69365, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69365;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69365);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AdminConfigurationHelper', admin::taghelpers::AdminConfigurationHelper);

