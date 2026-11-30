# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_DownloadItemsRequestHelperFactory;

class admin::taghelpers::DownloadItemsRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DownloadItemsRequestHelperFactory or admin::taghelpers::DownloadItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsRequestHelperFactory;
        $jci_DownloadItemsRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_DownloadItemsRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DownloadItemsRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_DownloadItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::DownloadItemsRequestHelper').new.jinit_DownloadItemsRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68682 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68682, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68682;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68682);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::DownloadItemsRequestHelperFactory', admin::taghelpers::DownloadItemsRequestHelperFactory);

