# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::PropertiesTag;
my $jci_TableTag;

class admin::tags::TableTag is tags::PropertiesTag {
    has $.jf_logUtil is rw = Any;
    has $.jf_enabled is rw = Any;
    has $.jf_tagHelperFactoryInterface is rw = Any;
    has $.jf_tagRequestHelperFactoryInterface is rw = Any;
    has $.jf_requestObject is rw = Any;
    has $.jf_current is rw = Any;
    has $.jf_total is rw = Any;

    submethod TWEAK() { $jci_TableTag or admin::tags::TableTag.jclinit; }

    method jclinit() {
        return if $jci_TableTag;
        $jci_TableTag = True;
        tags::PropertiesTag.jclinit;
    }

    method initFields_TableTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TableTag_0() {
        self.jinit_PropertiesTag_0();
        self.initFields_TableTag();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method setIsSelected_1($enabled is copy) {
        $!jf_enabled = $enabled;
    }
    method isEnabled_0() {
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_enabled))) {
            if ((JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($!jf_enabled) || ($!jf_enabled.compareTo_1('on') == 0))) {
                return True;
            }
        }
        return False;
    }
    method setTagHelperFactory_1($tagHelperFactoryInterface is copy) {
        $!jf_tagHelperFactoryInterface = $tagHelperFactoryInterface;
    }
    method getTagHelperFactoryInterface_0() {
        return $!jf_tagHelperFactoryInterface;
    }
    method setTagRequestHelperFactory_1($tagHelperFactoryInterface is copy) {
        $!jf_tagRequestHelperFactoryInterface = $tagHelperFactoryInterface;
    }
    method getTagRequestHelperFactoryInterface_0() {
        return $!jf_tagRequestHelperFactoryInterface;
    }
    method setCurrent_1($current is copy) {
        $!jf_current = $current;
    }
    method getCurrent_0() {
        return $!jf_current;
    }
    method setTotal_1($total is copy) {
        $!jf_total = $total;
    }
    method getTotal_0() {
        return $!jf_total;
    }
    method drop_0() {
        {
            my $anyType = self.getTagHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('drop', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN71753 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71753, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71753;
            my $error = 'Failed to drop table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71753);
                }
            } }
        }
    }
    method create_0() {
        {
            my $anyType = self.getTagHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('create', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN72268 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72268, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72268;
            my $error = 'Failed to create table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72268);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $anyType = self.getTagHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('restore', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN72768 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72768, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72768;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72768);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $anyType = self.getTagHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('backup', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN73268 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73268, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73268;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73268);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $helperClass = JR.getClass($!jf_requestObject);
            my $method = $helperClass.getMethod_2('insert', Any);
            my $result = $method.invoke_2($!jf_requestObject, Any);
            return $result;
            CATCH { default {
                my $jcaughtN73768 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73768, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73768;
            my $error = 'Failed to insert';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73768);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $helperClass = JR.getClass($!jf_requestObject);
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_delete, Any);
            my $result = $method.invoke_2($!jf_requestObject, Any);
            return $result;
            CATCH { default {
                my $jcaughtN74199 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74199, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74199;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74199);
                }
            } }
        }
    }
    method update_0() {
        {
            my $helperClass = JR.getClass($!jf_requestObject);
            my $method = $helperClass.getMethod_2('update', Any);
            my $result = $method.invoke_2($!jf_requestObject, Any);
            return $result;
            CATCH { default {
                my $jcaughtN74642 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74642, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74642;
            my $error = 'Failed to update';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN74642);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                my $request = self.jf_pageContext.getRequest_0();
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('TableTag Helper: ');
                $stringBuffer.append_1(JR.getClass(self.getTagHelperFactoryInterface_0()).getName_0());
                $stringBuffer.append_1(' Request URI: ');
                $stringBuffer.append_1($request.getRequestURI_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if (((self.getTagRequestHelperFactoryInterface_0()).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                    $!jf_logUtil.putF_3((JR.s('TableTag RequestHelper: ') ~ JR.s(JR.getClass(self.getTagRequestHelperFactoryInterface_0()).getName_0())), self, self.jf_tagStrings.jf_DO_START_TAG);
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                    $!jf_logUtil.putF_3('TableTag RequestHelper: null', self, self.jf_tagStrings.jf_DO_START_TAG);
                }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAG)) {
                $!jf_logUtil.putF_3((JR.s('TableTag this.getCommand(): ') ~ JR.str(self.getCommand_0())), self, self.jf_tagStrings.jf_DO_START_TAG);
            }
            if (self.isEnabled_0()) {
                if (((self.getCommand_0()).defined)) {
                    if ((((((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_INSERT_INTO) == 0)) || (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) || (self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_UPDATE) == 0))) {
                        $!jf_requestObject = self.getTagRequestHelperFactoryInterface_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
                    }
                    if (((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_INSERT_INTO) == 0))) {
                        self.insert_0();
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                        self.delete_0();
                    } elsif (((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::logic::communication::sql::SqlStrings').getInstance_0().jf_UPDATE) == 0))) {
                        self.update_0();
                    }
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_BACKUP) == 0)) {
                        my $output = self.backup_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                        return self.jsget_SKIP_BODY;
                    } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_RESTORE) == 0)) {
                        self.getPropertiesHashMap_0().put_2('current', self.getCurrent_0());
                        self.getPropertiesHashMap_0().put_2('total', self.getTotal_0());
                        my $output = self.restore_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                        return self.jsget_SKIP_BODY;
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DROP) == 0)) {
                        my $output = self.drop_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                        return self.jsget_SKIP_BODY;
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_CREATE) == 0)) {
                        my $output = self.create_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                        return self.jsget_SKIP_BODY;
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_INSERT) == 0)) {
                        my $output = self.insert_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_DELETE) == 0)) {
                        my $output = self.delete_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                    } elsif ((self.getCommand_0().compareTo_1(self.jf_commonStrings.jf_UPDATE) == 0)) {
                        my $output = self.update_0();
                        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGEXTRAOUTPUT)) {
                            self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                        }
                    }
                }
            }
            return self.jsget_EVAL_BODY_INCLUDE;
            CATCH { default {
                my $jcaughtN75077 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75077, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN75077;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN75077, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75077;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN75077);
                }
            } }
        }
    }
}


JR.register('admin::tags::TableTag', admin::tags::TableTag);

