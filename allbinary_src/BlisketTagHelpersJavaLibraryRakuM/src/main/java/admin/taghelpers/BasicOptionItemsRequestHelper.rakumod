# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_BasicOptionItemsRequestHelper;

class admin::taghelpers::BasicOptionItemsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_optionOneTitle is rw = Any;
    has $.jf_defaultOptionItem is rw = Any;
    has $.jf_defaultOptionValue is rw = Any;
    has $.jf_optionItem is rw = Any;
    has $.jf_optionValue is rw = Any;
    has $.jf_timeEntered is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsRequestHelper or admin::taghelpers::BasicOptionItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsRequestHelper;
        $jci_BasicOptionItemsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_BasicOptionItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_BasicOptionItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_BasicOptionItemsRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_optionItem = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_optionValue = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
        $!jf_optionOneTitle = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TITLE);
        $!jf_defaultOptionItem = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_DEFAULT_OPTION_ITEM);
        $!jf_defaultOptionValue = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_DEFAULT_OPTION_VALUE);
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_VALUE));
        $!jf_optionItem.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_ITEM));
        $!jf_optionValue.add_1($!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_VALUE));
        $!jf_timeEntered = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
    }
    method getHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2($!jf_basicItemData.jf_ID, $!jf_id);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_ITEM, $!jf_optionItem.get_1(0));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_VALUE, $!jf_optionValue.get_1(0));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_ITEM, $!jf_optionItem.get_1(1));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_VALUE, $!jf_optionValue.get_1(1));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_ITEM, $!jf_optionItem.get_1(2));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_VALUE, $!jf_optionValue.get_1(2));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_ITEM, $!jf_optionItem.get_1(3));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_VALUE, $!jf_optionValue.get_1(3));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_ITEM, $!jf_optionItem.get_1(4));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_VALUE, $!jf_optionValue.get_1(4));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_ITEM, $!jf_optionItem.get_1(5));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_VALUE, $!jf_optionValue.get_1(5));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_ITEM, $!jf_optionItem.get_1(6));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_VALUE, $!jf_optionValue.get_1(6));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_ITEM, $!jf_optionItem.get_1(7));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_VALUE, $!jf_optionValue.get_1(7));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_ITEM, $!jf_optionItem.get_1(8));
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_VALUE, $!jf_optionValue.get_1(8));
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
            my $size = $!jf_optionValue.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $values.add_1($!jf_optionValue.get_1($index));
                $values.add_1($!jf_optionItem.get_1($index));
            }
            }
            $values.add_1($time);
            $values.add_1($time);
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0().insert_1($values);
            my $success = (JR.s((JR.s('Successfully inserted ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74907 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74907, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74907;
            my $error = (JR.s((JR.s('Failed to insert ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'inserts()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74907);
                }
            } }
        }
    }
    method delete_0() {
        {
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0().delete_1($!jf_id);
            my $success = 'Successfully deleted';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75903 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75903, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75903;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75903);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Update Pricing Successful';
            my $values = self.getHashMap_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').getInstance_0().getBasicOptionItemsEntityInstance_0().update_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_id).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($success).toString_0(), self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76336 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76336, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76336;
            my $error = (JR.s('Failed to update: ') ~ JR.s($!jf_id));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76336);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicOptionItemsRequestHelper', admin::taghelpers::BasicOptionItemsRequestHelper);

