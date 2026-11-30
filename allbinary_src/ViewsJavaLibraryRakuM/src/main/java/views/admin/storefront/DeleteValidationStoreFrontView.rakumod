# Generated Code Do Not Modify
# package views.admin.storefront
use v6.d;
need JR;
need java::lang::Object;
need views::admin::storefront::StoreFrontComponent;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_DeleteValidationStoreFrontView;

class views::admin::storefront::DeleteValidationStoreFrontView is views::admin::storefront::StoreFrontComponent does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DeleteValidationStoreFrontView or views::admin::storefront::DeleteValidationStoreFrontView.jclinit; }

    method jclinit() {
        return if $jci_DeleteValidationStoreFrontView;
        $jci_DeleteValidationStoreFrontView = True;
        views::admin::storefront::StoreFrontComponent.jclinit;
    }

    method initFields_DeleteValidationStoreFrontView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DeleteValidationStoreFrontView_1($transformInfoInterface is copy) {
        self.jinit_StoreFrontComponent_1($transformInfoInterface);
        self.initFields_DeleteValidationStoreFrontView();
        self;
    }
    method isValid_0() {
        {
            my $valid = True;
            if ((JR.same(self.jf_newStoreFrontInterface.isNameValid_0(), False))) {
                $valid = False;
            }
            if ((!(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.jf_newStoreFrontInterface.getName_0())).defined)) {
                $valid = False;
            }
            self.jf_newStoreFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.jf_newStoreFrontInterface.getName_0());
            return $valid;
            CATCH { default {
                my $jcaughtN71240 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71240, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71240;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71240);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((JR.same(self.jf_newStoreFrontInterface.isNameValid_0(), False))) {
                $stringBuffer.append_1(self.jf_newStoreFrontInterface.nameValidationInfo_0());
            }
            if ((!(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.jf_newStoreFrontInterface.getName_0())).defined)) {
                $stringBuffer.append_1((JR.str(self.jf_newStoreFrontInterface) ~ JR.s(' does not exist.<br>')));
            }
            return 'Unkown Error';
            CATCH { default {
                my $jcaughtN71741 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71741, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71741;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN71741);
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
        return self.views::admin::storefront::StoreFrontComponent::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::storefront::DeleteValidationStoreFrontView', views::admin::storefront::DeleteValidationStoreFrontView);

