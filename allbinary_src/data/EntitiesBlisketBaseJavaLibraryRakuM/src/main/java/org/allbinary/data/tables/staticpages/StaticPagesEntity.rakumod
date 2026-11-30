# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::staticpages::StaticPagesEntityInterface;
my $jci_StaticPagesEntity;

class org::allbinary::data::tables::staticpages::StaticPagesEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::staticpages::StaticPagesEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_TABLENAME is rw = Any;

    submethod TWEAK() { $jci_StaticPagesEntity or org::allbinary::data::tables::staticpages::StaticPagesEntity.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesEntity;
        $jci_StaticPagesEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_StaticPagesEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_TABLENAME = 'staticpages';
        self;
    }
    method jinit_StaticPagesEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::StaticPagesDbInitInfo').new.jinit_StaticPagesDbInitInfo_0());
        self.initFields_StaticPagesEntity();
        self.setTableName_1($!jf_TABLENAME);
        self;
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN73278 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73278, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73278;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN73278);
                }
            } }
        }
    }
    method getFile_2($store is copy, $keywords is copy) {
        my $whereHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $whereHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $store);
        $whereHashMap.put_2($!jf_basicItemData.jf_KEYWORDS, $keywords);
        my $file = self.org::allbinary::logic::communication::sql::AbSqlBean::getField_2($whereHashMap, JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE);
        return $file;
    }
    method delete_1($keywords is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($!jf_basicItemData.jf_KEYWORDS, $keywords);
    }
    method dropTable_0() {
        my $returnStr = self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
        return $returnStr;
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3($!jf_basicItemData.jf_KEYWORDS, $updatedValues.get_1($!jf_basicItemData.jf_KEYWORDS), $updatedValues);
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_TABLENAME).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_SIXTY_CHAR_COLUMN_NOT_NULL).append_1($!jf_basicItemData.jf_KEYWORDS).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COMMA_SEP).append_1($!jf_basicItemData.jf_KEYWORDS).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
}


JR.register('org::allbinary::data::tables::staticpages::StaticPagesEntity', org::allbinary::data::tables::staticpages::StaticPagesEntity);

