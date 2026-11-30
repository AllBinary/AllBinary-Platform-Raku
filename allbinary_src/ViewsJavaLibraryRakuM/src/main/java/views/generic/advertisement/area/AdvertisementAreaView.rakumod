# Generated Code Do Not Modify
# package views.generic.advertisement.area
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_AdvertisementAreaView;

class views::generic::advertisement::area::AdvertisementAreaView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_advertisementAreaName is rw = Any;

    submethod TWEAK() { $jci_AdvertisementAreaView or views::generic::advertisement::area::AdvertisementAreaView.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementAreaView;
        $jci_AdvertisementAreaView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_AdvertisementAreaView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdvertisementAreaView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_AdvertisementAreaView();
        $!jf_advertisementAreaName = self.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME);
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $advertisementAreasEntityInterface = JR.c('org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory').getInstance_0();
            my $advertisementAreaInterface = $advertisementAreasEntityInterface.get_2(self.getTransformInfoInterface_0().getStoreName_0(), $!jf_advertisementAreaName);
            return Any;
            CATCH { default {
                my $jcaughtN70469 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70469, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70469;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70469);
                }
            } }
        }
    }
    method addDomNodeInterfaces_0() {
        self.addDomNodeInterface_1(self);
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN70898 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70898, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70898;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70898);
                }
            } }
        }
    }
}


JR.register('views::generic::advertisement::area::AdvertisementAreaView', views::generic::advertisement::area::AdvertisementAreaView);

