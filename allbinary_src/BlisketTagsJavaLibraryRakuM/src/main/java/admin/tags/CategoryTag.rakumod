# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_CategoryTag;

class admin::tags::CategoryTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_xsl is rw = Any;

    submethod TWEAK() { $jci_CategoryTag or admin::tags::CategoryTag.jclinit; }

    method jclinit() {
        return if $jci_CategoryTag;
        $jci_CategoryTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_CategoryTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryTag_0() {
        self.jinit_TableTag_0();
        self.initFields_CategoryTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::CategoryHelperFactory').new.jinit_CategoryHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::CategoryRequestHelperFactory').new.jinit_CategoryRequestHelperFactory_0());
        self;
    }
    method setXsl_1($value is copy) {
        $!jf_xsl = $value;
    }
    method viewCategory_0() {
        {
            my $anyType = JR.c('admin::taghelpers::CategoryRequestHelperFactory').new.jinit_CategoryRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('viewCategory', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70194 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70194, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70194;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70194, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70194;
            my $error = 'Failed to view a Category';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewCategory()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70194);
                }
            } }
        }
    }
    method viewCategories_0() {
        {
            my $anyType = JR.c('admin::taghelpers::CategoryRequestHelperFactory').new.jinit_CategoryRequestHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('viewCategories', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70731 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70731, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70731;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70731, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70731;
            my $error = 'Failed to view a Categories';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewCategories()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70731);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    self.getPropertiesHashMap_0().put_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATEFILENAME, $!jf_xsl);
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_VIEW) == 0)) {
                        my $output = self.viewCategory_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1($output);
                        }
                    } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_VIEW) == 0)) {
                        my $output = self.viewCategories_0();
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
                my $jcaughtN71268 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71268, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71268;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71268, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71268;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71268);
                }
            } }
        }
    }
}


JR.register('admin::tags::CategoryTag', admin::tags::CategoryTag);

