# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_StaticPagesTag;

class admin::tags::StaticPagesTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_xslFile is rw = Any;

    submethod TWEAK() { $jci_StaticPagesTag or admin::tags::StaticPagesTag.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesTag;
        $jci_StaticPagesTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_StaticPagesTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StaticPagesTag_0() {
        self.jinit_TableTag_0();
        self.initFields_StaticPagesTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::StaticPagesHelperFactory').new.jinit_StaticPagesHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::StaticPagesRequestHelperFactory').new.jinit_StaticPagesRequestHelperFactory_0());
        self;
    }
    method setXsl_1($value is copy) {
        $!jf_xslFile = $value;
    }
    method generateStaticPages_0() {
        {
            my $anyType = JR.c('admin::taghelpers::StaticPagesRequestHelperFactory').new.jinit_StaticPagesRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('generateStaticPages', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70253 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70253, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70253;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70253, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70253;
            my $error = 'Failed to generate staticpages table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'generateStaticPages()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70253);
                }
            } }
        }
    }
    method makePublic_0() {
        {
            my $anyType = JR.c('admin::taghelpers::StaticPagesRequestHelperFactory').new.jinit_StaticPagesRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('makePublic', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70794 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70794, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70794;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70794, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70794;
            my $error = 'Failed to makePublic';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'makePublic()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70794);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_GENERATESTATICPAGES) == 0)) {
                        self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATEFILENAME, $!jf_xslFile);
                        my $output = self.generateStaticPages_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1($output);
                        }
                    } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_MAKEPUBLIC) == 0)) {
                        my $output = self.makePublic_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1($output);
                        }
                    } else {
                        return self.admin::tags::TableTag::doStartTag_0();
                    }
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN71331 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71331, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71331;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71331, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71331;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71331);
                }
            } }
        }
    }
}


JR.register('admin::tags::StaticPagesTag', admin::tags::StaticPagesTag);

