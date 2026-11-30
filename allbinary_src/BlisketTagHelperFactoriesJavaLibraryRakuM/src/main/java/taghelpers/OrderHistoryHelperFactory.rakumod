# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderHistoryHelperFactory;

class taghelpers::OrderHistoryHelperFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryHelperFactory or taghelpers::OrderHistoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryHelperFactory;
        $jci_OrderHistoryHelperFactory = True;
    }

    method initFields_OrderHistoryHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::OrderHistoryHelper').new.jinit_OrderHistoryHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69543 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69543, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69543;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69543);
                }
            } }
        }
    }
}


JR.register('taghelpers::OrderHistoryHelperFactory', taghelpers::OrderHistoryHelperFactory);

