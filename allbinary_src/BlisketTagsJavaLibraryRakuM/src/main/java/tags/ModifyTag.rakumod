# Generated Code Do Not Modify
# package tags
use v6.d;
need JR;
need java::lang::Object;
need tags::HelperTag;
my $jci_ModifyTag;

class tags::ModifyTag is tags::HelperTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ModifyTag or tags::ModifyTag.jclinit; }

    method jclinit() {
        return if $jci_ModifyTag;
        $jci_ModifyTag = True;
        tags::HelperTag.jclinit;
    }

    method initFields_ModifyTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ModifyTag_1($tagHelperFactoryInterface is copy) {
        self.jinit_HelperTag_1($tagHelperFactoryInterface);
        self.initFields_ModifyTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method insert_0() {
        {
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2('insert', Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN69698 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69698, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69698;
            my $error = 'Failed to insert';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69698);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_delete, Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN70129 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70129, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70129;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70129);
                }
            } }
        }
    }
    method update_0() {
        {
            my $helperClass = JR.getClass(self.getHelper_0());
            my $method = $helperClass.getMethod_2('update', Any);
            my $result = $method.invoke_2(self.getHelper_0(), Any);
            return $result;
            CATCH { default {
                my $jcaughtN70572 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70572, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70572;
            my $error = 'Failed to update';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70572);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                my $request = self.jf_pageContext.getRequest_0();
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Command: ');
                $stringBuffer.append_1(self.getCommand_0());
                $stringBuffer.append_1(' Request URI: ');
                $stringBuffer.append_1($request.getRequestURI_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            }
            if (((self.getCommand_0()).defined)) {
                self.setHelper_0();
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                if ((self.getCommand_0().compareTo_1($commonStrings.jf_INSERT) == 0)) {
                    my $output = self.insert_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                        self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                    }
                } elsif ((self.getCommand_0().compareTo_1($commonStrings.jf_DELETE) == 0)) {
                    my $output = self.delete_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                        self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                    }
                } elsif ((self.getCommand_0().compareTo_1($commonStrings.jf_UPDATE) == 0)) {
                    my $output = self.update_0();
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                        self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                    }
                }
            }
            return self.jf_EVAL_BODY_INCLUDE;
            CATCH { default {
                my $jcaughtN71003 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71003, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71003;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN71003, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71003;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN71003);
                }
            } }
        }
    }
}


JR.register('tags::ModifyTag', tags::ModifyTag);

