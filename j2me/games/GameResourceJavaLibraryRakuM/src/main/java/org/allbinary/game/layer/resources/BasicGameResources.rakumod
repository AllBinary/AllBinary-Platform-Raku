# Generated Code Do Not Modify
# package org.allbinary.game.layer.resources
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGameResources;
my $jsf_BasicGameResources__stringBuffer = Any;

class org::allbinary::game::layer::resources::BasicGameResources is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_RESOURCE is rw = Any;
    has $.jf_RESOURCE_DESTROY is rw = Any;

    submethod TWEAK() { $jci_BasicGameResources or org::allbinary::game::layer::resources::BasicGameResources.jclinit; }

    method jclinit() {
        return if $jci_BasicGameResources;
        $jci_BasicGameResources = True;
        $jsf_BasicGameResources__stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
    }
    method jsget_stringBuffer() is rw { $jci_BasicGameResources or org::allbinary::game::layer::resources::BasicGameResources.jclinit; $jsf_BasicGameResources__stringBuffer }

    method initFields_BasicGameResources() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_RESOURCE = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_RESOURCE_DESTROY = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_BasicGameResources_0() {
        self.jinit_Object_0();
        self.initFields_BasicGameResources();
        self;
    }
    method init_2($ROOT is copy, $SIZE is copy) {
        {
            my $scale = JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().jf_SCALE.getValue_0().intValue_0();
            if ((($scale > 1) && (JR.i32($scale - 1) < $SIZE.elems))) {
                self.append_2($ROOT, $SIZE[JR.i32($scale - 1)]);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Invalid Value: ').appendint_1($scale).toString_0()));
            }
            CATCH { default {
                my $jcaughtN68063 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68063, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68063;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN68063);
                }
            } }
        }
    }
    method append_2($ROOT is copy, $sizeString is copy) {
        my $DESTROY = '_destroy';
        my $string = self.getString_0();
        $jsf_BasicGameResources__stringBuffer.delete_2(0, $jsf_BasicGameResources__stringBuffer.length_0());
        $jsf_BasicGameResources__stringBuffer.append_1($ROOT);
        $jsf_BasicGameResources__stringBuffer.append_1($string);
        $jsf_BasicGameResources__stringBuffer.append_1($sizeString);
        $!jf_RESOURCE = $jsf_BasicGameResources__stringBuffer.toString_0();
        $jsf_BasicGameResources__stringBuffer.delete_2(0, $jsf_BasicGameResources__stringBuffer.length_0());
        $jsf_BasicGameResources__stringBuffer.append_1($ROOT);
        $jsf_BasicGameResources__stringBuffer.append_1($DESTROY);
        $jsf_BasicGameResources__stringBuffer.append_1($string);
        $jsf_BasicGameResources__stringBuffer.append_1($sizeString);
        $!jf_RESOURCE_DESTROY = $jsf_BasicGameResources__stringBuffer.toString_0();
    }
    method getString_0() {
        return JR.c('org::allbinary::game::layer::resources::GameGraphicsResourceUtil').getInstance_0().getName_0();
    }
}


JR.register('org::allbinary::game::layer::resources::BasicGameResources', org::allbinary::game::layer::resources::BasicGameResources);

