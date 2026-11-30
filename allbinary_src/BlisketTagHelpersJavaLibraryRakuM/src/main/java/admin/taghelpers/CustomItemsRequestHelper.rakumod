# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_CustomItemsRequestHelper;

class admin::taghelpers::CustomItemsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_className is rw = Any;
    has $.jf_packageName is rw = Any;
    has $.jf_timeEntered is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_CustomItemsRequestHelper or admin::taghelpers::CustomItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_CustomItemsRequestHelper;
        $jci_CustomItemsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_CustomItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_CustomItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_CustomItemsRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
        $!jf_className = $!jf_request.getParameter_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME);
        $!jf_packageName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData').jsget_PACKAGE);
        $!jf_timeEntered = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
    }
    method getHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2($!jf_basicItemData.jf_ID, $!jf_id);
        $values.put_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, $!jf_className);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::custom::CustomItemData').jsget_PACKAGE, $!jf_packageName);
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
            $values.add_1($!jf_className);
            $values.add_1($!jf_packageName);
            $values.add_1($time);
            $values.add_1($time);
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory').getInstance_0().getCustomItemsEntityInstance_0().insert_1($values);
            my $success = (JR.s((JR.s('Successfully inserted ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72381 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72381, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72381;
            my $error = (JR.s((JR.s('Failed to insert ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'inserts()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72381);
                }
            } }
        }
    }
    method delete_0() {
        {
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory').getInstance_0().getCustomItemsEntityInstance_0().delete_1($!jf_id);
            my $success = 'Successfully deleted';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73188 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73188, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73188;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73188);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Update Pricing Successful';
            my $values = self.getHashMap_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory').getInstance_0().getCustomItemsEntityInstance_0().update_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_id).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($success).toString_0(), self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73621 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73621, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73621;
            my $error = (JR.s('Failed to update: ') ~ JR.s($!jf_id));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73621);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::CustomItemsRequestHelper', admin::taghelpers::CustomItemsRequestHelper);

