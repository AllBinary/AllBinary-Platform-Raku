# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::RTSLayerFormFactory;
my $jci_AdvancedRTSLayerFormFactory;

class org::allbinary::game::layer::AdvancedRTSLayerFormFactory is org::allbinary::game::input::RTSLayerFormFactory {
    has $.jf_logUtil is rw = Any;
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_AdvancedRTSLayerFormFactory or org::allbinary::game::layer::AdvancedRTSLayerFormFactory.jclinit; }

    method jclinit() {
        return if $jci_AdvancedRTSLayerFormFactory;
        $jci_AdvancedRTSLayerFormFactory = True;
        org::allbinary::game::input::RTSLayerFormFactory.jclinit;
    }

    method initFields_AdvancedRTSLayerFormFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdvancedRTSLayerFormFactory_2($label is copy, $itemArrayFactoryInterface is copy) {
        self.jinit_RTSLayerFormFactory_0();
        self.initFields_AdvancedRTSLayerFormFactory();
        my $scrollSelectionForm = JR.c('org::allbinary::graphics::form::ScrollSelectionForm').getNullScrollSelectionForm_0();
        {
            my $items = $itemArrayFactoryInterface.getItems_0();
            $scrollSelectionForm = JR.c('org::allbinary::game::layer::RTSScrollSelectionFormFactory').getInstance_2($label, $items);
            CATCH { default {
                my $jcaughtN80246 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80246, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80246;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN80246);
                }
            } }
        }
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method getInstance_1($rtsLayer is copy) {
        return $!jf_scrollSelectionForm;
    }
}


JR.register('org::allbinary::game::layer::AdvancedRTSLayerFormFactory', org::allbinary::game::layer::AdvancedRTSLayerFormFactory);

