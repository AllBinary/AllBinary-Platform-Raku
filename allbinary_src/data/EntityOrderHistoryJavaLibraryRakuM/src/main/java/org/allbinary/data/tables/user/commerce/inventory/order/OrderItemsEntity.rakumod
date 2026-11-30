# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface;
my $jci_OrderItemsEntity;

class org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_OrderItemsEntity or org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsEntity;
        $jci_OrderItemsEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_OrderItemsEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_tableName = 'orderitems';
        self;
    }
    method jinit_OrderItemsEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::HistoryDbInitInfo').new.jinit_HistoryDbInitInfo_0());
        self.initFields_OrderItemsEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method insert_2($userName is copy, $order is copy) {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {
            my $basket = $order.getBasket_0();
            my $items = $basket.getIds_0();
            my $ZERO_STRING = JR.c('org::allbinary::data::tables::TableDataFactory').getInstance_0().jf_ZERO_STRING;
            my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            my $inventoryEntity = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0().getInventoryEntityInstance_0();
            my $itemsArray = $items.toArray_0();
            my $itemsSize = $itemsArray.elems;
            {
                my $i = 0;
                loop (; ($i < $itemsSize); JR.inc('INT', $i, 1)) {
                my $item = $itemsArray[$i];
                my $itemInterface = $inventoryEntity.getItem_1($item);
                $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                $vector.add_1(JR.c('org::allbinary::data::generator::OrderItemIdGenerator').new.jinit_OrderItemIdGenerator_0().getNext_0());
                $vector.add_1($order.getId_0());
                $vector.add_1(JR.c('org::allbinary::data::tables::TableDataFactory').getInstance_0().jf_INTEGER_MAX_VALUE_STRING);
                $vector.add_1($userName);
                $vector.add_1($order.getStoreName_0());
                $vector.add_1($itemInterface.getId_0());
                $vector.add_1($basket.getNumberOf_1($item).toString_0());
                $vector.add_1($itemInterface.getNewOrUsed_0());
                $vector.add_1($itemInterface.getSummary_0());
                $vector.add_1($itemInterface.getDistributor_0());
                $vector.add_1($itemInterface.getIdUsedByDistributor_0());
                $vector.add_1($itemInterface.getProducedBy_0());
                $vector.add_1($itemInterface.getProductionDate_0());
                $vector.add_1($itemInterface.getStartProductionDate_0());
                $vector.add_1($itemInterface.getDescription_0());
                $vector.add_1($itemInterface.getKeywords_0());
                $vector.add_1($itemInterface.getCategory_0());
                $vector.add_1($itemInterface.getType_0());
                $vector.add_1($itemInterface.getSmallImage_0());
                $vector.add_1($itemInterface.getMediumImage_0());
                $vector.add_1($itemInterface.getLargeImage_0());
                $vector.add_1($itemInterface.getWeight_0());
                $vector.add_1($itemInterface.getPrice_0().toString_0());
                $vector.add_1($itemInterface.getComment_0());
                $vector.add_1($itemInterface.getCustoms_0());
                $vector.add_1($itemInterface.getDownloads_0());
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($EMPTY_STRING);
                $vector.add_1($ZERO_STRING);
                $vector.add_1($ZERO_STRING);
                $vector.add_1($ZERO_STRING);
                $vector.add_1($ZERO_STRING);
                self.insert_1($vector);
            }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3((JR.s('Command Success Added: ') ~ JR.str($items.size_0())), self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN79102 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79102, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79102;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4((JR.s('Command Failed: ') ~ JR.s($vector.toString_0())), self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN79102);
                }
            } }
        }
    }
    method setStatus_3($orderId is copy, $groupId is copy, $status is copy) {
        {
            my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $updateHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderId);
            $whereHashMap.put_2(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP, $groupId);
            $updateHashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, $status);
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($whereHashMap, $updateHashMap);
            CATCH { default {
                my $jcaughtN81628 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81628, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81628;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'setStatus', $e);
            }
                } else {
                    JR.throw($jcaughtN81628);
                }
            } }
        }
    }
    method isEverythingShipped_1($orderId is copy) {
        {
            my $itemStatusVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getColumnWhere_3(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS, JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderId);
            my $size = $itemStatusVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $status = $itemStatusVector.get_1($index);
                if (($status.compareTo_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPED) != 0)) {
                    return False;
                }
            }
            }
            return True;
            CATCH { default {
                my $jcaughtN82152 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82152, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82152;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'isEverythingShipped', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN82152);
                }
            } }
        }
    }
    method getBasketReview_1($orderId is copy) {
        {
            my $basketReview = JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketReview').new.jinit_BasketReview_0();
            my $keyValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keyValues.put_2(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID, $orderId);
            my $items = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keyValues);
            my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
            if (((($items).defined) && ($items.size_0() > 0))) {
                my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
                my $itemsArray = $items.toArray_0();
                my $itemsSize = $itemsArray.elems;
                {
                    my $i = 0;
                    loop (; ($i < $itemsSize); JR.inc('INT', $i, 1)) {
                    my $itemHashMap = $itemsArray[$i];
                    $itemHashMap.put_2($!jf_basicItemData.jf_INBASKETS, $EMPTY_STRING);
                    $itemHashMap.put_2($entryData.jf_ENABLE, $EMPTY_STRING);
                    $itemHashMap.put_2($entryData.jf_TIMECREATED, $EMPTY_STRING);
                    $itemHashMap.put_2($entryData.jf_LASTMODIFIED, $EMPTY_STRING);
                    $itemHashMap.put_2($!jf_basicItemData.jf_GROUPS, $EMPTY_STRING);
                    $itemHashMap.put_2($!jf_basicItemData.jf_OPTIONS, $EMPTY_STRING);
                    $itemHashMap.put_2($!jf_basicItemData.jf_PERMISSIONS, $EMPTY_STRING);
                    $itemHashMap.put_2($!jf_basicItemData.jf_SPECIALS, $EMPTY_STRING);
                    my $item = JR.c('org::allbinary::business::user::commerce::inventory::item::Item').new.jinit_Item_1($itemHashMap);
                    $basketReview.addItem_1($item);
                }
                }
                return $basketReview;
            } else {
                return Any;
            }
            CATCH { default {
                my $jcaughtN82715 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82715, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82715;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'getBasketReview', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN82715);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('CREATE TABLE ');
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(' (');
        $stringBuffer.append_1($entryData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderData').jsget_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_GROUP);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_NUMBER);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_NEWORUSED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_SUMMARY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DISTRIBUTOR);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_IDUSEDBYDISTRIBUTOR);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRODUCEDBY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRODUCTIONDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_STARTPRODUCTIONDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DESCRIPTION);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_KEYWORDS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_CATEGORY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_TYPE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_SMALLIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_MEDIUMIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_LARGEIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_WEIGHT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRICE);
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,');
        $stringBuffer.append_1($!jf_basicItemData.jf_COMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_CUSTOMS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DOWNLOADS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_COST);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TAX);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STREET);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CITY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_STATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_CODE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::address::ShippingAddressData').jsget_COUNTRY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::shipping::ShippingMethodData').jsget_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($entryData.jf_SPECIAL);
        $stringBuffer.append_1(' VARCHAR(255) ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_STATUS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELINFO);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELTYPE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_SHIPPEDDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_ORDERDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_TRANSDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData').jsget_CANCELDATE);
        $stringBuffer.append_1(' BIGINT(19) UNSIGNED ,');
        $stringBuffer.append_1('PRIMARY KEY(');
        $stringBuffer.append_1($entryData.jf_ID);
        $stringBuffer.append_1(') )');
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity', org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity);

