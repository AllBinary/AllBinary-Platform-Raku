# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::Table;
my $jci_UserHelper;

class admin::taghelpers::UserHelper is admin::taghelpers::Table {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_path is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_UserHelper or admin::taghelpers::UserHelper.jclinit; }

    method jclinit() {
        return if $jci_UserHelper;
        $jci_UserHelper = True;
        admin::taghelpers::Table.jclinit;
    }

    method initFields_UserHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UserHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Table_0();
        self.initFields_UserHelper();
        $!jf_hashMap = $hashMap;
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        $!jf_path = (JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH));
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method delete_0() {
        {
            my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($!jf_request).toHashMap_0();
            my $userName = JR.c('org::allbinary::business::user::username::UserName').new.jinit_UserName_1($requestHashMap);
            JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().deleteWhere_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName.get_0());
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Successfully Removed the user with ');
            $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
            $stringBuffer.append_1('=');
            $stringBuffer.append_1($userName.get_0());
            $stringBuffer.append_1(' from to the user table');
            my $success = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN88980 = JR.caught($_);
                if (JR.instanceOf($jcaughtN88980, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN88980;
            my $error = (JR.s((JR.s('Failed to remove user with ') ~ JR.s(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME))) ~ JR.s(' from User table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN88980);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $userInterface = JR.c('org::allbinary::business::user::NewUserFactory').getInstance_2($!jf_request, $!jf_hashMap);
            my $enable = $!jf_hashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($enable))) {
                $userInterface.setEnable_1($enable);
            }
            my $values = $userInterface.toVector_0();
            JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().insert_1($values);
            my $success = 'New User Successfully added to the Users Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'add()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN89777 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89777, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89777;
            my $error = 'Failed to add User';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'add()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN89777);
                }
            } }
        }
    }
    method update_0() {
        {
            my $user = JR.c('org::allbinary::business::user::NewUserFactory').getInstance_2($!jf_request, $!jf_hashMap);
            my $values = $user.toHashMap_0();
            JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().update_2($user.getUserName_0(), $values);
            my $success = 'New User Successfully added to the Users Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN90489 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90489, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90489;
            my $error = 'Failed to add User';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN90489);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN91035 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91035, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91035;
            my $error = 'Failed to drop user table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91035);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN91468 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91468, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91468;
            my $error = 'Failed to create user table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91468);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN91871 = JR.caught($_);
                if (JR.instanceOf($jcaughtN91871, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN91871;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN91871);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPER)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN92349 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92349, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92349;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN92349);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::UserHelper', admin::taghelpers::UserHelper);

