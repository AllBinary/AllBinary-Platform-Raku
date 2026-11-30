# Generated Code Do Not Modify
# package views.generic.user
use v6.d;
need JR;
need java::lang::Object;
need views::generic::user::UserView;
need org::allbinary::logic::control::validate::ValidationComponentInterface;
my $jci_NewUserView;

class views::generic::user::NewUserView is views::generic::user::UserView does org::allbinary::logic::control::validate::ValidationComponentInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NewUserView or views::generic::user::NewUserView.jclinit; }

    method jclinit() {
        return if $jci_NewUserView;
        $jci_NewUserView = True;
        views::generic::user::UserView.jclinit;
    }

    method initFields_NewUserView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NewUserView_1($transformInfoInterface is copy) {
        self.jinit_UserView_1($transformInfoInterface);
        self.initFields_NewUserView();
        self.jf_user = JR.c('org::allbinary::business::user::NewUserFactory').getInstance_0();
        self;
    }
    method isValid_0() {
        {
            return True;
            CATCH { default {
                my $jcaughtN70520 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70520, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70520;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, self.jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70520);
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
                my $jcaughtN70754 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70754, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70754;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN70754);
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
        return self.views::generic::user::UserView::getTransformInfoInterface_0();
    }
}


JR.register('views::generic::user::NewUserView', views::generic::user::NewUserView);

