# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_UserHelperFactory;

class admin::taghelpers::UserHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_UserHelperFactory or admin::taghelpers::UserHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_UserHelperFactory;
        $jci_UserHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_UserHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_UserHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_UserHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::UserHelper').new.jinit_UserHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN85217 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85217, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85217;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN85217);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::UserHelperFactory', admin::taghelpers::UserHelperFactory);

