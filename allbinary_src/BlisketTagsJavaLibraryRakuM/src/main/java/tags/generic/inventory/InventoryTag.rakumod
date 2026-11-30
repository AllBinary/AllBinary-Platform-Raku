# Generated Code Do Not Modify
# package tags.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_InventoryTag;

class tags::generic::inventory::InventoryTag is tags::StoreValidationTransformTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InventoryTag or tags::generic::inventory::InventoryTag.jclinit; }

    method jclinit() {
        return if $jci_InventoryTag;
        $jci_InventoryTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_InventoryTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InventoryTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_InventoryTag();
        self;
    }
    method search_0() {
        {
            my $anyType = JR.c('taghelpers::InventoryHelperFactory').new.jinit_InventoryHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('search', Any);
            my $result = $method.invoke_2($anyType, Any);
            self.jf_pageContext.getOut_0().print_1($result);
            CATCH { default {
                my $jcaughtN70473 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70473, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70473;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70473, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70473;
            my $error = 'Failed to search Inventory by keyword';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'search()', $e);
            }
            {
                self.jf_pageContext.getOut_0().print_1((JR.s($error) ~ JR.s('<br>')));
                self.jf_pageContext.getOut_0().print_1((JR.s((JR.s('Exception: ') ~ JR.str($e))) ~ JR.s('<br>')));
                CATCH { default {
                    my $jcaughtN70962 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70962, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN70962;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                    $!jf_logUtil.put_4('Exception in Exception Handling', self, 'search()', $e);
                }
                    } else {
                        JR.throw($jcaughtN70962);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN70473);
                }
            } }
        }
    }
    method viewSummary_0() {
        {
            my $anyType = JR.c('taghelpers::InventoryHelperFactory').new.jinit_InventoryHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2('viewSummary', Any);
            my $result = $method.invoke_2($anyType, Any);
            self.jf_pageContext.getOut_0().print_1($result);
            CATCH { default {
                my $jcaughtN71274 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71274, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71274;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71274, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71274;
            my $error = 'Failed to View Summary';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'viewSummary()', $e);
            }
            {
                self.jf_pageContext.getOut_0().print_1((JR.s($error) ~ JR.s('<br>')));
                self.jf_pageContext.getOut_0().print_1((JR.s((JR.s('Exception: ') ~ JR.str($e))) ~ JR.s('<br>')));
                CATCH { default {
                    my $jcaughtN71763 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71763, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN71763;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                    $!jf_logUtil.put_4('Exception in Exception Handling', self, 'viewSummary())', $e);
                }
                    } else {
                        JR.throw($jcaughtN71763);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN71274);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (((self.getCommand_0()).defined)) {
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_SEARCH) == 0)) {
                    self.setName_1('Basic Search Inventory View');
                    self.setObjectFile_1('views.generic.inventory.AutoSearchValidationInventoryView');
                    self.search_0();
                    return self.jsget_EVAL_BODY_INCLUDE;
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEWSUMMARY) == 0)) {
                    self.setName_1('Basic Inventory View');
                    self.setObjectFile_1('views.generic.inventory.AutoValidationInventoryView');
                    self.viewSummary_0();
                    return self.jsget_EVAL_BODY_INCLUDE;
                } elsif ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_VIEW) == 0)) {
                    self.setName_1('Basic Inventory View');
                    self.setObjectFile_1('views.generic.inventory.AutoValidationInventoryView');
                    return self.tags::StoreValidationTransformTag::doStartTag_0();
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View Command: ') ~ JR.str(self.getCommand_0()))));
                }
            }
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Command Null'));
            CATCH { default {
                my $jcaughtN72075 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72075, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72075;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN72075, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72075;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN72075);
                }
            } }
        }
    }
}


JR.register('tags::generic::inventory::InventoryTag', tags::generic::inventory::InventoryTag);

