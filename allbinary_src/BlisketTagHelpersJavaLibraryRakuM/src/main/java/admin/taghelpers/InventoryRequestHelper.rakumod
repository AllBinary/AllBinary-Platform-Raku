# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_InventoryRequestHelper;

class admin::taghelpers::InventoryRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_itemInterface is rw = Any;

    submethod TWEAK() { $jci_InventoryRequestHelper or admin::taghelpers::InventoryRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_InventoryRequestHelper;
        $jci_InventoryRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_InventoryRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_InventoryRequestHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_InventoryRequestHelper();
        my $inventoryTag = $propertiesHashMap.get_1(JR.c('admin::tags::AbTagData').jsget_PARENT);
        my $itemView = JR.c('admin::taghelpers::InventoryItemViewParentTagHelper').getInstance_0().getInventoryItemView_1($inventoryTag);
        $!jf_itemInterface = $itemView.getItemInterface_0();
        self;
    }
    method insert_0() {
        {
            my $dataMappingInterface = self.getItemInterface_0();
            my $values = $dataMappingInterface.toVector_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().insert_1($values);
            my $success = 'Successfully Added Product';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71943 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71943, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71943;
            my $error = 'Failed to add item to Inventory';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71943);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $dataMappingInterface = self.getItemInterface_0();
            my $id = $dataMappingInterface.getKey_0();
            JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0().deleteWhere_2($!jf_basicItemData.jf_ID, $id);
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Successfully Removed the item with ');
            $stringBuffer.append_1($!jf_basicItemData.jf_ID);
            $stringBuffer.append_1('=');
            $stringBuffer.append_1($id);
            $stringBuffer.append_1(' from to the Inventory table');
            my $success = $stringBuffer.toString_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            return $success;
            CATCH { default {
                my $jcaughtN72477 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72477, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72477;
            my $error = 'Failed to remove item with from Inventory';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_tagStrings.jf_DO_START_TAG, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72477);
                }
            } }
        }
    }
    method update_0() {
        {
            self.delete_0();
            self.insert_0();
            my $success = 'Item Successfully Updated';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73254 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73254, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73254;
            my $error = 'Failed To Update Item';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73254);
                }
            } }
        }
    }
    method getItemInterface_0() {
        return $!jf_itemInterface;
    }
}


JR.register('admin::taghelpers::InventoryRequestHelper', admin::taghelpers::InventoryRequestHelper);

