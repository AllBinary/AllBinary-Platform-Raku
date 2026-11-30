# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomLoaderHelper;

class admin::taghelpers::CustomLoaderHelper is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_CustomLoaderHelper or admin::taghelpers::CustomLoaderHelper.jclinit; }

    method jclinit() {
        return if $jci_CustomLoaderHelper;
        $jci_CustomLoaderHelper = True;
    }

    method initFields_CustomLoaderHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_CustomLoaderHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_CustomLoaderHelper();
        self;
    }
    method jinit_CustomLoaderHelper_0() {
        self.jinit_Object_0();
        self.initFields_CustomLoaderHelper();
        self;
    }
    method getWebappPath_0() {
        {
            return JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0();
            CATCH { default {
                my $jcaughtN68489 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68489, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68489;
            return Any;
                } else {
                    JR.throw($jcaughtN68489);
                }
            } }
        }
    }
    method setWebappPath_1($path is copy) {
        {
            my $urlGlobals = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
            $urlGlobals.setWebappPath_1($path);
            JR.c('org::allbinary::globals::URLGLOBALS').init_1($urlGlobals);
            CATCH { default {
                my $jcaughtN68603 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68603, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68603;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'setWebappPath()', $e);
            }
                } else {
                    JR.throw($jcaughtN68603);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::CustomLoaderHelper', admin::taghelpers::CustomLoaderHelper);

