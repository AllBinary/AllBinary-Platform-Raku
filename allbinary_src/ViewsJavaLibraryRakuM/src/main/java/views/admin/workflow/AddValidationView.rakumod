# Generated Code Do Not Modify
# package views.admin.workflow
use v6.d;
need JR;
need java::lang::Object;
need views::admin::workflow::WorkFlowView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_AddValidationView;

class views::admin::workflow::AddValidationView is views::admin::workflow::WorkFlowView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;

    submethod TWEAK() { $jci_AddValidationView or views::admin::workflow::AddValidationView.jclinit; }

    method jclinit() {
        return if $jci_AddValidationView;
        $jci_AddValidationView = True;
        views::admin::workflow::WorkFlowView.jclinit;
    }

    method initFields_AddValidationView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_AddValidationView_1($transformInfoInterface is copy) {
        self.jinit_WorkFlowView_1($transformInfoInterface);
        self.initFields_AddValidationView();
        self.jf_workFlowInterface = JR.c('org::allbinary::logic::control::workflow::NewWorkFlowFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, self.getPropertiesHashMap_0(), self.getPageContext_0());
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN71882 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71882, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71882;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN71882);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if (((JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().get_2(self.jf_workFlowInterface.getName_0(), self.getTransformInfoInterface_0().getStoreName_0())).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                    $!jf_logUtil.putF_3('Workflow already exist', self, 'validationInfo()');
                }
                $stringBuffer.append_1('The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN72120 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72120, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72120;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN72120);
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


JR.register('views::admin::workflow::AddValidationView', views::admin::workflow::AddValidationView);

