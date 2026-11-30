# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_DownloadItemsRequestHelper;

class admin::taghelpers::DownloadItemsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_downloadableItem is rw = Any;

    submethod TWEAK() { $jci_DownloadItemsRequestHelper or admin::taghelpers::DownloadItemsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsRequestHelper;
        $jci_DownloadItemsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_DownloadItemsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DownloadItemsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_DownloadItemsRequestHelper();
        my $inventoryTag = $hashMap.get_1(JR.c('admin::tags::AbTagData').jsget_PARENT);
        my $inventoryItemViewParentTagHelper = JR.c('admin::taghelpers::InventoryItemViewParentTagHelper').getInstance_0();
        my $downloadableInventoryItemView = $inventoryItemViewParentTagHelper.getDownloadableInventoryItemView_1($inventoryTag);
        $!jf_downloadableItem = $downloadableInventoryItemView.getDownloadableItem_0();
        self;
    }
    method insert_0() {
        {
            my $vector = $!jf_downloadableItem.toVector_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0().insert_1($vector);
            my $success = (JR.s((JR.s('Successfully inserted ') ~ JR.s($!jf_downloadableItem.getId_0()))) ~ JR.s(' into downloaditems table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71834 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71834, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71834;
            my $error = (JR.s((JR.s('Failed to insert ') ~ JR.s($!jf_downloadableItem.getId_0()))) ~ JR.s(' into downloaditems table'));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'inserts()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71834);
                }
            } }
        }
    }
    method delete_0() {
        {
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0().delete_1($!jf_downloadableItem.getId_0());
            my $success = 'Successfully deleted';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72376 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72376, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72376;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72376);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Update Successful';
            my $values = $!jf_downloadableItem.toHashMap_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').getInstance_0().getDownloadItemsEntityInstance_0().update_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3((JR.s((JR.s($!jf_downloadableItem.getId_0()) ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE))) ~ JR.s($success)), self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72817 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72817, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72817;
            my $error = (JR.s('Failed to update: ') ~ JR.s($!jf_downloadableItem.getId_0()));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72817);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::DownloadItemsRequestHelper', admin::taghelpers::DownloadItemsRequestHelper);

