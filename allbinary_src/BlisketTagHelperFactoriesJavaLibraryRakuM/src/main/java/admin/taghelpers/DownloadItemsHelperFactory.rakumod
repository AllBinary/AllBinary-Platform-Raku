# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_DownloadItemsHelperFactory;

class admin::taghelpers::DownloadItemsHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_DownloadItemsHelperFactory or admin::taghelpers::DownloadItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsHelperFactory;
        $jci_DownloadItemsHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_DownloadItemsHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_DownloadItemsHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_DownloadItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::DownloadItemsHelper').new.jinit_DownloadItemsHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68547 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68547, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68547;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68547);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::DownloadItemsHelperFactory', admin::taghelpers::DownloadItemsHelperFactory);

