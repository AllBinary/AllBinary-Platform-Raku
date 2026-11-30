# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads
use v6.d;
need JR;
need java::lang::Object;
my $jci_DownloadItemsEntityFactory;
my $jsf_DownloadItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DownloadItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsEntityFactory;
        $jci_DownloadItemsEntityFactory = True;
        $jsf_DownloadItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory').new.jinit_DownloadItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_DownloadItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory.jclinit; $jsf_DownloadItemsEntityFactory__instance }

    method initFields_DownloadItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_DownloadItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory.jclinit;
        return $jsf_DownloadItemsEntityFactory__instance;
    }
    method jinit_DownloadItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_DownloadItemsEntityFactory();
        self;
    }
    method getDownloadItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity').new.jinit_DownloadItemsEntity_0();
            CATCH { default {
                my $jcaughtN71314 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71314, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71314;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71314);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityFactory);

