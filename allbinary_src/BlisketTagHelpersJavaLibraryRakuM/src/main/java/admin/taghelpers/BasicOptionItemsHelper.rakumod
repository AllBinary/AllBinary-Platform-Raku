# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_BasicOptionItemsHelper;

class admin::taghelpers::BasicOptionItemsHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsHelper or admin::taghelpers::BasicOptionItemsHelper.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsHelper;
        $jci_BasicOptionItemsHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_BasicOptionItemsHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicOptionItemsHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_BasicOptionItemsHelper();
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72018 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72018, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72018;
            my $error = 'Failed to create table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72018);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN72429 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72429, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72429;
            my $error = 'Failed to drop pricing tables';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72429);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $basicOptionItemsEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0();
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2($basicOptionItemsEntity, $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN72870 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72870, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72870;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72870);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN73398 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73398, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73398;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73398);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicOptionItemsHelper', admin::taghelpers::BasicOptionItemsHelper);

