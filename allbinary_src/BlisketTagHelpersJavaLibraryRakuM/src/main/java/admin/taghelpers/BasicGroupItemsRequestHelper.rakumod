# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_BasicGroupItemsRequestHelper;

class admin::taghelpers::BasicGroupItemsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_itemOne is rw = Any;
    has $.jf_itemTwo is rw = Any;
    has $.jf_itemThree is rw = Any;
    has $.jf_itemFour is rw = Any;
    has $.jf_itemFive is rw = Any;
    has $.jf_itemSix is rw = Any;
    has $.jf_itemSeven is rw = Any;
    has $.jf_itemEight is rw = Any;
    has $.jf_itemNine is rw = Any;
    has $.jf_itemTen is rw = Any;
    has $.jf_timeEntered is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_BasicGroupItemsRequestHelper or admin::taghelpers::BasicGroupItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsRequestHelper;
        $jci_BasicGroupItemsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_BasicGroupItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_BasicGroupItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_BasicGroupItemsRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_id = $!jf_request.getParameter_1($!jf_basicItemData.jf_ID);
        $!jf_itemOne = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_ONE);
        $!jf_itemTwo = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_TWO);
        $!jf_itemThree = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_THREE);
        $!jf_itemFour = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_FOUR);
        $!jf_itemFive = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_FIVE);
        $!jf_itemSix = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_SIX);
        $!jf_itemSeven = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_SEVEN);
        $!jf_itemEight = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_EIGHT);
        $!jf_itemNine = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_NINE);
        $!jf_itemTen = $!jf_request.getParameter_1(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_TEN);
        $!jf_timeEntered = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $!jf_request.getParameter_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
    }
    method getHashMap_0() {
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $values.put_2($!jf_basicItemData.jf_ID, $!jf_id);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_ONE, $!jf_itemOne);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_TWO, $!jf_itemTwo);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_THREE, $!jf_itemThree);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_FOUR, $!jf_itemFour);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_FIVE, $!jf_itemFive);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_SIX, $!jf_itemSix);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_SEVEN, $!jf_itemSeven);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_EIGHT, $!jf_itemEight);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_NINE, $!jf_itemNine);
        $values.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData').jsget_ITEM_TEN, $!jf_itemTen);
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
            $values.add_1($!jf_itemOne);
            $values.add_1($!jf_itemTwo);
            $values.add_1($!jf_itemThree);
            $values.add_1($!jf_itemFour);
            $values.add_1($!jf_itemFive);
            $values.add_1($!jf_itemSix);
            $values.add_1($!jf_itemSeven);
            $values.add_1($!jf_itemEight);
            $values.add_1($!jf_itemNine);
            $values.add_1($!jf_itemTen);
            $values.add_1($time);
            $values.add_1($time);
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory').getInstance_0().getBasicGroupItemsEntityInstance_0().insert_1($values);
            my $success = (JR.s((JR.s('Successfully inserted ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73526 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73526, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73526;
            my $error = (JR.s((JR.s('Failed to insert ') ~ JR.s($!jf_id))) ~ JR.s(' into items table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'inserts()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73526);
                }
            } }
        }
    }
    method delete_0() {
        {
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory').getInstance_0().getBasicGroupItemsEntityInstance_0().delete_1($!jf_id);
            my $success = 'Successfully deleted';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN74605 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74605, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74605;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74605);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Update Pricing Successful';
            my $values = self.getHashMap_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory').getInstance_0().getBasicGroupItemsEntityInstance_0().update_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_id).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).append_1($success).toString_0(), self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75038 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75038, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75038;
            my $error = (JR.s('Failed to update: ') ~ JR.s($!jf_id));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75038);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicGroupItemsRequestHelper', admin::taghelpers::BasicGroupItemsRequestHelper);

