# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoObjectFactory;
my $jsf_TransformInfoObjectFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectFactory or org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectFactory;
        $jci_TransformInfoObjectFactory = True;
        $jsf_TransformInfoObjectFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory').new.jinit_TransformInfoObjectFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectFactory or org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory.jclinit; $jsf_TransformInfoObjectFactory__instance }

    method initFields_TransformInfoObjectFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectFactory or org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory.jclinit;
        return $jsf_TransformInfoObjectFactory__instance;
    }
    method jinit_TransformInfoObjectFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectFactory();
        self;
    }
    method getInstance_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.putF_3((JR.s('Creating View: ') ~ JR.s($transformInfoInterface.getName_0())), self, $commonStrings.jf_GET_INSTANCE);
            }
            my $params = JR.newArray(1, Any);
            my $classes = JR.newArray(1, Any);
            $classes[0] = JR.classOf('org::allbinary::logic::visual::transform::info::TransformInfoInterface');
            $params[0] = $transformInfoInterface;
            my $anyType = JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_4($abeClientInformation, $transformInfoInterface.getObjectFile_0(), $classes, $params);
            if ((!($anyType).defined)) {
                if ((($transformInfoInterface).defined)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1("\nNo Such View Name: ");
                    $stringBuffer.append_1($transformInfoInterface.getName_0());
                    $stringBuffer.append_1("\nNo Such View Object: ");
                    $stringBuffer.append_1($transformInfoInterface.getObjectFile_0());
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such View Object since transformInfo is null'));
                }
            }
            return $anyType;
            CATCH { default {
                my $jcaughtN70145 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70145, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70145;
            my $error = 'Failed To Get Instance: ';
            if ((($transformInfoInterface).defined)) {
                $error = (JR.s($error) ~ JR.s($transformInfoInterface.getName_0()));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($error, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70145, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70145;
            my $error = 'Failed To Get Instance: ';
            if ((($transformInfoInterface).defined)) {
                $error = (JR.s($error) ~ JR.s($transformInfoInterface.getName_0()));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($error, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70145);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory', org::allbinary::logic::visual::transform::info::TransformInfoObjectFactory);

