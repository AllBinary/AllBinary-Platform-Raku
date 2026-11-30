# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformsGeneratorUtil;
my $jsf_TransformsGeneratorUtil__instance = Any;

class org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformsGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil.jclinit; }

    method jclinit() {
        return if $jci_TransformsGeneratorUtil;
        $jci_TransformsGeneratorUtil = True;
        $jsf_TransformsGeneratorUtil__instance = JR.c('org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil').new.jinit_TransformsGeneratorUtil_0();
    }
    method jsget_instance() is rw { $jci_TransformsGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil.jclinit; $jsf_TransformsGeneratorUtil__instance }

    method initFields_TransformsGeneratorUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformsGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil.jclinit;
        return $jsf_TransformsGeneratorUtil__instance;
    }
    method jinit_TransformsGeneratorUtil_0() {
        self.jinit_Object_0();
        self.initFields_TransformsGeneratorUtil();
        self;
    }
    method generateComponentsFromObjectConfig_3($abeClientInformation is copy, $transformInfoInterface is copy, $group is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Started Group: ') ~ JR.s($group)), self, 'generateComponentsFromObjectConfig(2)');
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface.getObjectConfigInterface_0();
        my $result = self.generateComponentsFromObjectConfig_4($abeClientInformation, $transformInfoObjectConfigInterface, $transformInfoInterface, $group);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('End Group: ') ~ JR.s($group)), self, 'generateComponentsFromObjectConfig(2)');
        }
        return $result;
    }
    method generateComponentsFromObjectConfig_4($abeClientInformation is copy, $transformInfoObjectConfigInterface is copy, $transformInfoInterface is copy, $group is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Started Group: ') ~ JR.s($group)), self, 'generateComponentsFromObjectConfig()');
        }
        my $transformInfoObjectConfigComponentVector = $transformInfoObjectConfigInterface.getTransformsGroup_1($group);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Processing ');
            $stringBuffer.appendint_1($transformInfoObjectConfigComponentVector.size_0());
            $stringBuffer.append_1(' Components Group: ');
            $stringBuffer.append_1($group);
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'generateComponentsFromObjectConfig()');
        }
        if (($transformInfoObjectConfigComponentVector.size_0() < 1)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Pages Generated For Template.'));
        }
        my $size = $transformInfoObjectConfigComponentVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $transformInfoObjectConfigComponent = $transformInfoObjectConfigComponentVector.get_1($index);
            JR.c('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil').getInstance_0().generate_3($abeClientInformation, $transformInfoObjectConfigComponent, $transformInfoInterface);
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3((JR.s('Done Group: ') ~ JR.s($group)), self, 'generateComponentsFromObjectConfig()');
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('<!-- Generated all template views successfully for View: ');
        $stringBuffer.append_1($transformInfoInterface.getName_0());
        $stringBuffer.append_1('-->');
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil', org::allbinary::logic::visual::transform::generator::TransformsGeneratorUtil);

