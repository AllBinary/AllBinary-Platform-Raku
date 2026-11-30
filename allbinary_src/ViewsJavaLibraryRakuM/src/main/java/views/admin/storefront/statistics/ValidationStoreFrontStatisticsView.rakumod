# Generated Code Do Not Modify
# package views.admin.storefront.statistics
use v6.d;
need JR;
need java::lang::Object;
need views::admin::storefront::statistics::StoreFrontStatisticsComponent;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_ValidationStoreFrontStatisticsView;

class views::admin::storefront::statistics::ValidationStoreFrontStatisticsView is views::admin::storefront::statistics::StoreFrontStatisticsComponent does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_newStoreFrontInterface is rw = Any;

    submethod TWEAK() { $jci_ValidationStoreFrontStatisticsView or views::admin::storefront::statistics::ValidationStoreFrontStatisticsView.jclinit; }

    method jclinit() {
        return if $jci_ValidationStoreFrontStatisticsView;
        $jci_ValidationStoreFrontStatisticsView = True;
        views::admin::storefront::statistics::StoreFrontStatisticsComponent.jclinit;
    }

    method initFields_ValidationStoreFrontStatisticsView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ValidationStoreFrontStatisticsView_1($transformInfoInterface is copy) {
        self.jinit_StoreFrontStatisticsComponent_1($transformInfoInterface);
        self.initFields_ValidationStoreFrontStatisticsView();
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            return $valid;
            CATCH { default {
                my $jcaughtN70626 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70626, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70626;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70626);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Never');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN70895 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70895, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70895;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN70895);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method getTransformInfoInterface_0() {
        return self.views::admin::storefront::statistics::StoreFrontStatisticsComponent::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::storefront::statistics::ValidationStoreFrontStatisticsView', views::admin::storefront::statistics::ValidationStoreFrontStatisticsView);

