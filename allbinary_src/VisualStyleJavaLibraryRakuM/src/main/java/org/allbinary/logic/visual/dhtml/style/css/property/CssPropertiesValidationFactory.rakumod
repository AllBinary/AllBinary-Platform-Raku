# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssPropertiesValidationFactory;

class org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory is java::lang::Object {

    submethod TWEAK() { $jci_CssPropertiesValidationFactory or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory.jclinit; }

    method jclinit() {
        return if $jci_CssPropertiesValidationFactory;
        $jci_CssPropertiesValidationFactory = True;
    }

    method initFields_CssPropertiesValidationFactory() {
        self;
    }
    method jinit_CssPropertiesValidationFactory_0() {
        self.jinit_Object_0();
        self.initFields_CssPropertiesValidationFactory();
        self;
    }
    multi method getInstance_1($nodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::NodeList')) }) {
        $jci_CssPropertiesValidationFactory or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory.jclinit;
        my $propertiesVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $nodeList.item_1($index);
            if (($node.getNodeName_0().compareTo_1(JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyData').getInstance_0().jf_NAME) == 0)) {
                my $cssPropertyValidationInterface = JR.c('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyValidationFactory').getInstance_1($node);
                $propertiesVector.add_1($cssPropertyValidationInterface);
            }
        }
        }
        return $propertiesVector;
    }
    multi method getInstance_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_CssPropertiesValidationFactory or org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory.jclinit;
        my $styles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        return $styles;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory', org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory);

