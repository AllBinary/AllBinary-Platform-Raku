# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
use v6.d;
need JR;
need java::lang::Object;
my $jci_CategoryLoaderFactory;

class org::allbinary::data::tree::category::CategoryLoaderFactory is java::lang::Object {

    submethod TWEAK() { $jci_CategoryLoaderFactory or org::allbinary::data::tree::category::CategoryLoaderFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryLoaderFactory;
        $jci_CategoryLoaderFactory = True;
    }

    method initFields_CategoryLoaderFactory() {
        self;
    }
    method jinit_CategoryLoaderFactory_0() {
        self.jinit_Object_0();
        self.initFields_CategoryLoaderFactory();
        self;
    }
    method getInstance_1($categoryFactoryInterface is copy) {
        $jci_CategoryLoaderFactory or org::allbinary::data::tree::category::CategoryLoaderFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tree::category::CategoryLoader').new.jinit_CategoryLoader_1($categoryFactoryInterface);
            CATCH { default {
                my $jcaughtN68860 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68860, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68860;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'CategoryNodeFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68860);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::category::CategoryLoaderFactory', org::allbinary::data::tree::category::CategoryLoaderFactory);

