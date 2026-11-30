# Generated Code Do Not Modify
# package views
use v6.d;
need JR;
need java::lang::Object;
my $jci_ValidationOnlyTempUtil;
my $jsf_ValidationOnlyTempUtil__instance = Any;

class views::ValidationOnlyTempUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ValidationOnlyTempUtil or views::ValidationOnlyTempUtil.jclinit; }

    method jclinit() {
        return if $jci_ValidationOnlyTempUtil;
        $jci_ValidationOnlyTempUtil = True;
        $jsf_ValidationOnlyTempUtil__instance = JR.c('views::ValidationOnlyTempUtil').new.jinit_ValidationOnlyTempUtil_0();
    }
    method jsget_instance() is rw { $jci_ValidationOnlyTempUtil or views::ValidationOnlyTempUtil.jclinit; $jsf_ValidationOnlyTempUtil__instance }

    method initFields_ValidationOnlyTempUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ValidationOnlyTempUtil or views::ValidationOnlyTempUtil.jclinit;
        return $jsf_ValidationOnlyTempUtil__instance;
    }
    method jinit_ValidationOnlyTempUtil_0() {
        self.jinit_Object_0();
        self.initFields_ValidationOnlyTempUtil();
        self;
    }
    method view_1($validationComponentInterface is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('View Name: ') ~ JR.s($validationComponentInterface.getTransformInfoInterface_0().getName_0())), self, 'view()');
            }
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            CATCH { default {
                my $jcaughtN69001 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69001, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69001;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69001);
                }
            } }
        }
    }
}


JR.register('views::ValidationOnlyTempUtil', views::ValidationOnlyTempUtil);

