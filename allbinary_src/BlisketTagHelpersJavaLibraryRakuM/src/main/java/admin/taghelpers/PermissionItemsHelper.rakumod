# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_PermissionItemsHelper;

class admin::taghelpers::PermissionItemsHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_PermissionItemsHelper or admin::taghelpers::PermissionItemsHelper.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsHelper;
        $jci_PermissionItemsHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_PermissionItemsHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PermissionItemsHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_PermissionItemsHelper();
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN69847 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69847, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69847;
            my $error = 'Failed to create table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69847);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN70258 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70258, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70258;
            my $error = 'Failed to drop pricing tables';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70258);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN70699 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70699, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70699;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70699);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Backup Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN71192 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71192, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71192;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71192);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PermissionItemsHelper', admin::taghelpers::PermissionItemsHelper);

