# Generated Code Do Not Modify
# package views.admin.customizers
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CustomizersView;

class views::admin::customizers::CustomizersView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_customizersVector is rw = Any;

    submethod TWEAK() { $jci_CustomizersView or views::admin::customizers::CustomizersView.jclinit; }

    method jclinit() {
        return if $jci_CustomizersView;
        $jci_CustomizersView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }

    method initFields_CustomizersView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CustomizersView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_CustomizersView();
        $!jf_customizersVector = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().getNames_1(self.getWeblisketSession_0().getStoreName_0());
        self;
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData').jsget_NAME);
            my $unsortedCustomizerViewVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $size = $!jf_customizersVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $viewName = $!jf_customizersVector.get_1($index);
                if ((((($viewName.indexOf_1(JR.c('org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData').jsget_NAME) > 0) && ($viewName.indexOf_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_EDIT) > 0)) && ($viewName.indexOf_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData').getInstance_0().jf_VIEWNAMEKEY) > 0)) && ($viewName.indexOf_1(JR.c('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData').getInstance_0().jf_VIEWNAMEKEY) > 0))) {
                    $unsortedCustomizerViewVector.add_1($viewName);
                }
            }
            }
            my $objectArray = $unsortedCustomizerViewVector.toArray_0();
            JR.c('java::util::Arrays').sort_2($objectArray, JR.c('org::allbinary::logic::control::sort::StringComparator').new.jinit_StringComparator_0());
            {
                my $index = 0;
                loop (; ($index < $objectArray.elems); JR.inc('INT', $index, 1)) {
                my $viewName = $objectArray[$index];
                my $viewNameNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($document, JR.c('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData').jsget_NAME, $viewName, JR.c('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil').getInstance_0().getPageNameHack_2($viewName, self.getWeblisketSession_0().getStoreName_0()));
                $node.appendChild_1($viewNameNode);
            }
            }
            return $node;
            CATCH { default {
                my $jcaughtN72981 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72981, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72981;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_XSLLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'toXmlNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72981);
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
                my $jcaughtN74287 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74287, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74287;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74287);
                }
            } }
        }
    }
}


JR.register('views::admin::customizers::CustomizersView', views::admin::customizers::CustomizersView);

