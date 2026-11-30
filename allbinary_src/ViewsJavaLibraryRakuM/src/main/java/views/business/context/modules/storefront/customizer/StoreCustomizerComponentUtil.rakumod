# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreCustomizerComponentUtil;
my $jsf_StoreCustomizerComponentUtil__instance = Any;

class views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreCustomizerComponentUtil or views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil.jclinit; }

    method jclinit() {
        return if $jci_StoreCustomizerComponentUtil;
        $jci_StoreCustomizerComponentUtil = True;
        $jsf_StoreCustomizerComponentUtil__instance = JR.c('views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil').new.jinit_StoreCustomizerComponentUtil_0();
    }
    method jsget_instance() is rw { $jci_StoreCustomizerComponentUtil or views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil.jclinit; $jsf_StoreCustomizerComponentUtil__instance }

    method initFields_StoreCustomizerComponentUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StoreCustomizerComponentUtil or views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil.jclinit;
        return $jsf_StoreCustomizerComponentUtil__instance;
    }
    method jinit_StoreCustomizerComponentUtil_0() {
        self.jinit_Object_0();
        self.initFields_StoreCustomizerComponentUtil();
        self;
    }
    method generate_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Generating Modified Views For: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'generateModifiedViews()');
        }
        my $customizerUtil = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0();
        my $allCustomizedViews = $customizerUtil.getTransformInfoObjectConfigGroupComponentNodes_1($transformInfoInterface);
        my $size = $allCustomizedViews.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextTransformInfoInterface = $allCustomizedViews.get_1($index);
            my $allViewsToBeModified = $customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize_2($transformInfoInterface, $nextTransformInfoInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('View or component that was modified by a Customizer: ') ~ JR.s($nextTransformInfoInterface.getName_0())), self, 'generateModifiedViews()');
            }
            self.generate_3($abeClientInformation, $transformInfoInterface, $allViewsToBeModified);
        }
        }
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method generate_3($abeClientInformation is copy, $transformInfoInterface is copy, $allViewsToBeModifiedVector is copy) {
        my $customizerUtil = JR.c('views::business::context::modules::storefront::customizer::CustomizerUtil').getInstance_0();
        my $size = $allViewsToBeModifiedVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextTransformInfoInterface = $allViewsToBeModifiedVector.get_1($index);
            my $specifiedTransformInfoInterface = $customizerUtil.getTransformInfoInterfaceToCustomize_2($transformInfoInterface, $nextTransformInfoInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Retrieved: ') ~ JR.s($specifiedTransformInfoInterface.getName_0())), self, 'generateModifiedViews()');
            }
            JR.c('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil').getInstance_0().generate_3($abeClientInformation, $nextTransformInfoInterface, $specifiedTransformInfoInterface);
        }
        }
    }
}


JR.register('views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil', views::business::context::modules::storefront::customizer::StoreCustomizerComponentUtil);

