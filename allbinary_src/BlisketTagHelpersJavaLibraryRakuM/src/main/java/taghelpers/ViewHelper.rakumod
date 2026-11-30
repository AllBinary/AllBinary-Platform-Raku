# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::TransformInterface;
my $jci_ViewHelper;

class taghelpers::ViewHelper is java::lang::Object does org::allbinary::logic::visual::transform::TransformInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_componentInterface is rw = Any;
    has $.jf_NO_TYPE is rw = 0;

    submethod TWEAK() { $jci_ViewHelper or taghelpers::ViewHelper.jclinit; }

    method jclinit() {
        return if $jci_ViewHelper;
        $jci_ViewHelper = True;
    }

    method initFields_ViewHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        $!jf_NO_TYPE = 0;
        self;
    }
    method jinit_ViewHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_ViewHelper();
        $!jf_componentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, $hashMap, $pageContext);
        self;
    }
    method getTypeId_0() {
        return $!jf_NO_TYPE;
    }
    method view_0() {
        {
            return $!jf_componentInterface.view_0();
            CATCH { default {
                my $jcaughtN70732 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70732, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70732;
            my $error = 'Failed to View: ';
            if ((($!jf_componentInterface).defined)) {
                $error = (JR.str($error) ~ JR.s(JR.getClass($!jf_componentInterface).getName_0()));
            } else {
                $error = (JR.str($error) ~ JR.s('Unknown'));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70732);
                }
            } }
        }
    }
    method toXmlDoc_0() {
        {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Hmm: ') ~ JR.str($!jf_componentInterface.getTransformDocumentInterface_0().getDoc_0()))));
            CATCH { default {
                my $jcaughtN71091 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71091, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71091;
            my $error = 'Failed to View: ';
            if ((($!jf_componentInterface).defined)) {
                $error = (JR.str($error) ~ JR.s(JR.getClass($!jf_componentInterface).getName_0()));
            } else {
                $error = (JR.str($error) ~ JR.s('Unknown'));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71091);
                }
            } }
        }
    }
    method getViewObject_0() {
        return $!jf_componentInterface;
    }
    method getTransformInfoInterface_0() {
        return $!jf_componentInterface.getTransformInfoInterface_0();
    }
    method getTransformDocumentInterface_0() {
        return Any;
    }
    method setTransformDocumentInterface_1($viewDocumentInterface is copy) {
        return;
    }
}


JR.register('taghelpers::ViewHelper', taghelpers::ViewHelper);

