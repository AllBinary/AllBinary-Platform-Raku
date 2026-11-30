# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
use v6.d;
need JR;
need java::lang::Object;
my $jci_CssElementsValidationFactory;

class org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory is java::lang::Object {

    submethod TWEAK() { $jci_CssElementsValidationFactory or org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory.jclinit; }

    method jclinit() {
        return if $jci_CssElementsValidationFactory;
        $jci_CssElementsValidationFactory = True;
    }

    method initFields_CssElementsValidationFactory() {
        self;
    }
    method jinit_CssElementsValidationFactory_0() {
        self.jinit_Object_0();
        self.initFields_CssElementsValidationFactory();
        self;
    }
    multi method getInstance_1($cssElementStyleNodeList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        $jci_CssElementsValidationFactory or org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory.jclinit;
        my $styles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $cssElementStyleNodeList.size_0();
        my $cssElementStyleNode = Any;
        my $cssValidationInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $cssElementStyleNode = $cssElementStyleNodeList.get_1($index);
            $cssValidationInterface = JR.c('org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory').getInstance_1($cssElementStyleNode);
            $styles.add_1($cssValidationInterface);
        }
        }
        return $styles;
    }
    multi method getInstance_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        $jci_CssElementsValidationFactory or org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory.jclinit;
        my $styles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        return $styles;
    }
}


JR.register('org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory', org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory);

