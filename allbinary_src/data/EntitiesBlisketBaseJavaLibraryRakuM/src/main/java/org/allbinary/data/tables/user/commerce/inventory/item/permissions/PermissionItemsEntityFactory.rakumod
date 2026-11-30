# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions
use v6.d;
need JR;
need java::lang::Object;
my $jci_PermissionItemsEntityFactory;
my $jsf_PermissionItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PermissionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsEntityFactory;
        $jci_PermissionItemsEntityFactory = True;
        $jsf_PermissionItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory').new.jinit_PermissionItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_PermissionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory.jclinit; $jsf_PermissionItemsEntityFactory__instance }

    method initFields_PermissionItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_PermissionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory.jclinit;
        return $jsf_PermissionItemsEntityFactory__instance;
    }
    method jinit_PermissionItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_PermissionItemsEntityFactory();
        self;
    }
    method getPermissionItemsEntityInstance_0() {
        $jci_PermissionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntity').new.jinit_PermissionItemsEntity_0();
            CATCH { default {
                my $jcaughtN71352 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71352, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71352;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'PermissionItemsEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71352);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory);

