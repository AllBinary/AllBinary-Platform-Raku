# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_StaticPagesRequestHelperFactory;

class admin::taghelpers::StaticPagesRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StaticPagesRequestHelperFactory or admin::taghelpers::StaticPagesRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesRequestHelperFactory;
        $jci_StaticPagesRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_StaticPagesRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StaticPagesRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_StaticPagesRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::StaticPagesRequestHelper').new.jinit_StaticPagesRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68835 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68835, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68835;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68835);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::StaticPagesRequestHelperFactory', admin::taghelpers::StaticPagesRequestHelperFactory);

