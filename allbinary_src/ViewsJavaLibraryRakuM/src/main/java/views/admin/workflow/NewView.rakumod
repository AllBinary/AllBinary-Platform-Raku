# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::admin::workflow::WorkFlowView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewView;

class views::admin::workflow::NewView is views::admin::workflow::WorkFlowView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_NewView or views::admin::workflow::NewView.jclinit; }

    method jclinit() {
        return if $jci_NewView;
        $jci_NewView = True;
        views::admin::workflow::WorkFlowView.jclinit;
    }

    method initFields_NewView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_NewView_1($transformInfoInterface is copy) {
        self.jinit_WorkFlowView_1($transformInfoInterface);
        self.initFields_NewView();
        my $httpTransformInfoInterface = self.getTransformInfoInterface_0();
        self.jf_workFlowInterface = JR.c('org::allbinary::logic::control::workflow::NewWorkFlowFactory').getInstance_0().getInstance_2($!jf_abeClientInformation, $httpTransformInfoInterface.getPropertiesHashMap_0().get_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME));
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN71345 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71345, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71345;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71345);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Please Contact Administrator');
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN71579 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71579, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71579;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN71579);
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
        return self.views::admin::workflow::WorkFlowView::getTransformInfoInterface_0();
    }
}


JR.register('views::admin::workflow::NewView', views::admin::workflow::NewView);

