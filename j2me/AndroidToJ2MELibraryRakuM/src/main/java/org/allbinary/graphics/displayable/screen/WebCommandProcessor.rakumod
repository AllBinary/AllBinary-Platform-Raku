# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_WebCommandProcessor;
my $jsf_WebCommandProcessor__instance = Any;

class org::allbinary::graphics::displayable::screen::WebCommandProcessor is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_aboutCommandProcessor is rw = Any;
    has $.jf_WEB_VIEW_ACTIVITY is rw = Any;
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_WebCommandProcessor or org::allbinary::graphics::displayable::screen::WebCommandProcessor.jclinit; }

    method jclinit() {
        return if $jci_WebCommandProcessor;
        $jci_WebCommandProcessor = True;
        $jsf_WebCommandProcessor__instance = JR.c('org::allbinary::graphics::displayable::screen::WebCommandProcessor').new.jinit_WebCommandProcessor_0();
    }
    method jsget_instance() is rw { $jci_WebCommandProcessor or org::allbinary::graphics::displayable::screen::WebCommandProcessor.jclinit; $jsf_WebCommandProcessor__instance }

    method initFields_WebCommandProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_aboutCommandProcessor = JR.c('org::allbinary::graphics::displayable::screen::AboutCommandProcessor').getInstance_0();
        $!jf_WEB_VIEW_ACTIVITY = 'org.allbinary.android.activity.WebViewActivity';
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_WebCommandProcessor_0() {
        self.jinit_Object_0();
        self.initFields_WebCommandProcessor();
        self;
    }
    method getInstance_0() {
        $jci_WebCommandProcessor or org::allbinary::graphics::displayable::screen::WebCommandProcessor.jclinit;
        return $jsf_WebCommandProcessor__instance;
    }
    method process_3($midletCommandListener is copy, $command is copy, $canvas is copy) {
        {
            my $context = $!jf_aboutCommandProcessor.getContext_0();
            my $intent = JR.c('android::content::Intent').new.jinit_Intent_2($context, JR.c('org::allbinary::TsUtil').getInstance_0().getClassClassLoader_1(self).loadClass_1($!jf_WEB_VIEW_ACTIVITY));
            $intent.putExtra_2($!jf_aboutCommandProcessor.jf_URL, $!jf_list.removeAt_1(0));
            $intent.setFlags_1(JR.c('android::content::Intent').jsget_FLAG_ACTIVITY_NEW_TASK);
            $context.startActivity_1($intent);
            CATCH { default {
                my $jcaughtN76996 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76996, JR.c('java::lang::ClassNotFoundException'))) {
                    my $e = $jcaughtN76996;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'process', $e);
                } else {
                    JR.throw($jcaughtN76996);
                }
            } }
        }
    }
}


JR.register('org::allbinary::graphics::displayable::screen::WebCommandProcessor', org::allbinary::graphics::displayable::screen::WebCommandProcessor);

