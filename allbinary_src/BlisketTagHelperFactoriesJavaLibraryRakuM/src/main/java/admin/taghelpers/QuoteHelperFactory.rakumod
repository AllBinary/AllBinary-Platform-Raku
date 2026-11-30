# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_QuoteHelperFactory;

class admin::taghelpers::QuoteHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_QuoteHelperFactory or admin::taghelpers::QuoteHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_QuoteHelperFactory;
        $jci_QuoteHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_QuoteHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_QuoteHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_QuoteHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::QuoteHelper').new.jinit_QuoteHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69307 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69307, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69307;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69307);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::QuoteHelperFactory', admin::taghelpers::QuoteHelperFactory);

