# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformFactory;
my $jsf_TransformFactory__instance = Any;

class org::allbinary::logic::visual::transform::TransformFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TransformFactory or org::allbinary::logic::visual::transform::TransformFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformFactory;
        $jci_TransformFactory = True;
        $jsf_TransformFactory__instance = JR.c('org::allbinary::logic::visual::transform::TransformFactory').new.jinit_TransformFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformFactory or org::allbinary::logic::visual::transform::TransformFactory.jclinit; $jsf_TransformFactory__instance }

    method initFields_TransformFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformFactory or org::allbinary::logic::visual::transform::TransformFactory.jclinit;
        return $jsf_TransformFactory__instance;
    }
    method jinit_TransformFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformFactory();
        self;
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $viewName is copy where { !.defined || $_ ~~ Str }, $ownerTransformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Creating Transform: ') ~ JR.s($viewName)), self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            my $ownerTransformInfoHttpInterface = $ownerTransformInfoInterface;
            my $transformInfoEntity = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
            my $transformInfoInterface = $transformInfoEntity.get_3($viewName, $ownerTransformInfoHttpInterface.getPropertiesHashMap_0(), $ownerTransformInfoHttpInterface.getPageContext_0());
            if ((!($transformInfoInterface).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such View In DB: ') ~ JR.s($viewName))));
            }
            $transformInfoInterface.setChild_0();
            my $anyType = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory').getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Created Transform: ') ~ JR.s($viewName)), self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            return $anyType;
            CATCH { default {
                my $jcaughtN73363 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73363, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73363;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73363);
                }
            } }
        }
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $propertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        {
            my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Creating Transform: ') ~ JR.str($propertiesHashMap.get_1($transformInfoData.jf_NAME))), self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            my $transformInfoEntity = JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0();
            my $transformInfoInterface = $transformInfoEntity.get_3($propertiesHashMap.get_1($transformInfoData.jf_NAME), $propertiesHashMap, $pageContext);
            if ((($transformInfoInterface).defined)) {
                $transformInfoInterface.override_1($propertiesHashMap);
            } else {
                $transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpFactory').getInstance_2($propertiesHashMap, $pageContext);
            }
            my $anyType = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory').getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Created Transform: ') ~ JR.str($propertiesHashMap.get_1($transformInfoData.jf_NAME))), self, $!jf_commonStrings.jf_GET_INSTANCE);
            }
            return $anyType;
            CATCH { default {
                my $jcaughtN74293 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74293, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74293;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Failed To Get Instance: ');
                $stringBuffer.append_1($propertiesHashMap.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME));
                $stringBuffer.append_1('->TransformFactory');
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74293);
                }
            } }
        }
    }
    method getInstance_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Creating Transform: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'getInstance(TransformInfoInterface)');
            }
            my $anyType = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory').getInstance_0().getInstance_2($abeClientInformation, $transformInfoInterface);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                $!jf_logUtil.putF_3((JR.s('Created Transform: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'getInstance(TransformInfoInterface)');
            }
            return $anyType;
            CATCH { default {
                my $jcaughtN75523 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75523, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75523;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'getInstance(TransformInfoInterface)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN75523);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::TransformFactory', org::allbinary::logic::visual::transform::TransformFactory);

