# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_XmlOptionItemsRequestHelperFactory;

class admin::taghelpers::XmlOptionItemsRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_XmlOptionItemsRequestHelperFactory or admin::taghelpers::XmlOptionItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemsRequestHelperFactory;
        $jci_XmlOptionItemsRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_XmlOptionItemsRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_XmlOptionItemsRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_XmlOptionItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::XmlOptionItemsRequestHelper').new.jinit_XmlOptionItemsRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68731 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68731, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68731;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68731);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::XmlOptionItemsRequestHelperFactory', admin::taghelpers::XmlOptionItemsRequestHelperFactory);

