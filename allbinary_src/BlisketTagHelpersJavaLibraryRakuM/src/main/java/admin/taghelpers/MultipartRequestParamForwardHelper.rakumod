# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultipartRequestParamForwardHelper;

class admin::taghelpers::MultipartRequestParamForwardHelper is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_requestMapInterface is rw = Any;
    has $.jf_page is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_paramVector is rw = Any;

    submethod TWEAK() { $jci_MultipartRequestParamForwardHelper or admin::taghelpers::MultipartRequestParamForwardHelper.jclinit; }

    method jclinit() {
        return if $jci_MultipartRequestParamForwardHelper;
        $jci_MultipartRequestParamForwardHelper = True;
    }

    method initFields_MultipartRequestParamForwardHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_MultipartRequestParamForwardHelper_5($parentHelperTag is copy, $page is copy, $command is copy, $paramVector is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_MultipartRequestParamForwardHelper();
        $!jf_pageContext = $pageContext;
        $!jf_page = $page;
        $!jf_command = $command;
        $!jf_paramVector = $paramVector;
        $!jf_requestMapInterface = JR.c('admin::taghelpers::InventoryItemViewParentTagHelper').getInstance_0().getRequestMapInterface_1($parentHelperTag);
        self;
    }
    method forward_0() {
        {
            if (self.shouldForward_0()) {
                my $params = self.getParams_0();
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1($!jf_page);
                $stringBuffer.append_1($params);
                $!jf_pageContext.forward_1($stringBuffer.toString_0());
            }
            CATCH { default {
                my $jcaughtN70356 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70356, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70356;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'forward()', $e);
            }
                } else {
                    JR.throw($jcaughtN70356);
                }
            } }
        }
    }
    method getParams_0() {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $AMP = $commonSeps.jf_AMPERSAND;
        my $QUESTION = $commonSeps.jf_QUESTION;
        my $EQUALS = $commonSeps.jf_EQUALS;
        my $hashMap = $!jf_requestMapInterface.getRequestHashMap_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $size = $!jf_paramVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $key = $!jf_paramVector.get_1($index);
            my $value = $hashMap.get_1($key);
            if (($index != 0)) {
                $stringBuffer.append_1($AMP);
            } else {
                $stringBuffer.append_1($QUESTION);
            }
            $stringBuffer.append_1($key);
            $stringBuffer.append_1($EQUALS);
            $stringBuffer.append_1($value);
        }
        }
        return $stringBuffer.toString_0();
    }
    method shouldForward_0() {
        my $hashMap = $!jf_requestMapInterface.getRequestHashMap_0();
        my $requestCommand = $hashMap.get_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_ADMINCOMMAND);
        if ((JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_command) || (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($requestCommand)) && ($!jf_command.compareTo_1($requestCommand) == 0))))) {
            return True;
        }
        return False;
    }
}


JR.register('admin::taghelpers::MultipartRequestParamForwardHelper', admin::taghelpers::MultipartRequestParamForwardHelper);

