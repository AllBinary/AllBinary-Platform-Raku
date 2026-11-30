# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
my $jci_AcceptableResponseGenerator;
my $jsf_AcceptableResponseGenerator__instance = Any;

class org::allbinary::logic::communication::http::AcceptableResponseGenerator is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AcceptableResponseGenerator or org::allbinary::logic::communication::http::AcceptableResponseGenerator.jclinit; }

    method jclinit() {
        return if $jci_AcceptableResponseGenerator;
        $jci_AcceptableResponseGenerator = True;
        $jsf_AcceptableResponseGenerator__instance = JR.c('org::allbinary::logic::communication::http::AcceptableResponseGenerator').new.jinit_AcceptableResponseGenerator_0();
    }
    method jsget_instance() is rw { $jci_AcceptableResponseGenerator or org::allbinary::logic::communication::http::AcceptableResponseGenerator.jclinit; $jsf_AcceptableResponseGenerator__instance }

    method initFields_AcceptableResponseGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_AcceptableResponseGenerator or org::allbinary::logic::communication::http::AcceptableResponseGenerator.jclinit;
        return $jsf_AcceptableResponseGenerator__instance;
    }
    method jinit_AcceptableResponseGenerator_0() {
        self.jinit_Object_0();
        self.initFields_AcceptableResponseGenerator();
        self;
    }
    method get_1($httpServletRequest is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $acceptableResponseUtil = JR.c('org::allbinary::logic::communication::http::AcceptableResponseUtil').getInstance_0();
            my $acceptable = $httpServletRequest.getHeader_1('accept');
            my $result = $acceptableResponseUtil.getTagName_1(0);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTP)) {
                $!jf_logUtil.putF_3((JR.s('Request Type: ') ~ JR.s($acceptable)), self, $commonStrings.jf_GET);
            }
            if ((($acceptable).defined)) {
                my $size = $acceptableResponseUtil.size_0();
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    if (($acceptable.compareTo_1($acceptableResponseUtil.get_1($index)) == 0)) {
                        $result = $acceptableResponseUtil.getTagName_1($index);
                    }
                }
                }
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTP)) {
                $!jf_logUtil.putF_3((JR.s('Response Type: ') ~ JR.s($result)), self, $commonStrings.jf_GET);
            }
            return $result;
            CATCH { default {
                my $jcaughtN68404 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68404, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68404;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68404);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::http::AcceptableResponseGenerator', org::allbinary::logic::communication::http::AcceptableResponseGenerator);

