# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_PermissionItemsRequestHelper;

class admin::taghelpers::PermissionItemsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_enabled is rw = Any;
    has $.jf_number is rw = Any;
    has $.jf_who is rw = Any;
    has $.jf_what is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_remoteAddr is rw = Any;
    has $.jf_startTime is rw = Any;
    has $.jf_endTime is rw = Any;
    has $.jf_price is rw = Any;
    has $.jf_timeEntered is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_PermissionItemsRequestHelper or admin::taghelpers::PermissionItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsRequestHelper;
        $jci_PermissionItemsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_PermissionItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_PermissionItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_PermissionItemsRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
        $!jf_number = $!jf_request.getParameter_1($!jf_basicItemData.jf_NUMBER);
        $!jf_enabled = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
        $!jf_who = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHO);
        $!jf_what = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHAT);
        $!jf_type = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_TYPE);
        $!jf_remoteAddr = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_REMOTE_ADDR);
        $!jf_startTime = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_START_TIME);
        $!jf_endTime = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_END_TIME);
        $!jf_price = $!jf_request.getParameter_1($!jf_basicItemData.jf_PRICE);
        $!jf_timeEntered = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
    }
    method getHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2($!jf_basicItemData.jf_ID, $!jf_id);
        $values.put_2($!jf_basicItemData.jf_NUMBER, $!jf_number);
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enabled);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHO, $!jf_who);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHAT, $!jf_what);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_TYPE, $!jf_type);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_REMOTE_ADDR, $!jf_remoteAddr);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_START_TIME, $!jf_startTime);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_END_TIME, $!jf_endTime);
        $values.put_2($!jf_basicItemData.jf_PRICE, $!jf_price);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $values;
    }
    method insert_0() {
        {
            my $calendar = JR.c('java::util::Calendar').getInstance_0();
            my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($!jf_id);
            $values.add_1($!jf_number);
            $values.add_1($!jf_enabled);
            $values.add_1($!jf_who);
            $values.add_1($!jf_what);
            $values.add_1($!jf_type);
            $values.add_1($!jf_remoteAddr);
            $values.add_1($!jf_startTime);
            $values.add_1($!jf_endTime);
            $values.add_1($!jf_price);
            $values.add_1($time);
            $values.add_1($time);
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0().insert_1($values);
            my $success = (JR.s((JR.s('Successfully inserted ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73382 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73382, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73382;
            my $error = (JR.s((JR.s('Failed to insert ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'inserts()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73382);
                }
            } }
        }
    }
    method delete_0() {
        {
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0().delete_1($!jf_id);
            my $success = 'Successfully deleted';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74427 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74427, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74427;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74427);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Update Pricing Successful';
            my $values = self.getHashMap_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').getInstance_0().getPermissionItemsEntityInstance_0().update_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_id).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($success).toString_0(), self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74860 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74860, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74860;
            my $error = (JR.s('Failed to update: ') ~ JR.s($!jf_id));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74860);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::PermissionItemsRequestHelper', admin::taghelpers::PermissionItemsRequestHelper);

