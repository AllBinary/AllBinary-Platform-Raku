# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_CustomLoaderTag;

class admin::tags::CustomLoaderTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_webappPath is rw = Any;

    submethod TWEAK() { $jci_CustomLoaderTag or admin::tags::CustomLoaderTag.jclinit; }

    method jclinit() {
        return if $jci_CustomLoaderTag;
        $jci_CustomLoaderTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_CustomLoaderTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CustomLoaderTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_CustomLoaderTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setWebappPath_1($value is copy) {
        $!jf_webappPath = $value;
    }
    method setCustomLoaderWebappPath_0() {
        {
            my $urlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
            $urlGlobals.setWebappPath_1($!jf_webappPath);
            JR.c('org::allbinary::globals::URLGLOBALS').init_1($urlGlobals);
            CATCH { default {
                my $jcaughtN69121 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69121, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69121;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setCustomLoaderWebappPath()', $e);
            }
                } else {
                    JR.throw($jcaughtN69121);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if ((($!jf_command).defined)) {
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_SET) == 0)) {
                    self.setCustomLoaderWebappPath_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN69425 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69425, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN69425;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN69425, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69425;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN69425);
                }
            } }
        }
    }
}


JR.register('admin::tags::CustomLoaderTag', admin::tags::CustomLoaderTag);

