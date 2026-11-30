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
    has $.jf_propertiesHashMap is rw = Any;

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
            my $anyType = JR.c('admin::taghelpers::CustomLoaderHelperFactory').new.jinit_CustomLoaderHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $methodParams = [JR.getClass($!jf_webappPath),];
            my $methodArgs = [$!jf_webappPath,];
            my $setMethod = $helperClass.getMethod_2('setWebappPath', $methodParams);
            $setMethod.invoke_2($anyType, $methodArgs);
            CATCH { default {
                my $jcaughtN70957 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70957, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70957;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70957, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70957;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setCustomLoaderWebappPath()', $e);
            }
                } else {
                    JR.throw($jcaughtN70957);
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
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_SET) == 0)) {
                    self.setCustomLoaderWebappPath_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71514 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71514, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71514;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71514, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71514;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71514);
                }
            } }
        }
    }
}


JR.register('admin::tags::CustomLoaderTag', admin::tags::CustomLoaderTag);

