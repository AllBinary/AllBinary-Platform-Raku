# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CategoryView;

class org::allbinary::business::category::CategoryView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_categoryInterface is rw = Any;

    submethod TWEAK() { $jci_CategoryView or org::allbinary::business::category::CategoryView.jclinit; }

    method jclinit() {
        return if $jci_CategoryView;
        $jci_CategoryView = True;
    }

    method initFields_CategoryView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryView_1($categoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CategoryView();
        $!jf_categoryInterface = $categoryInterface;
        self;
    }
    method getCategoryInterface_0() {
        return $!jf_categoryInterface;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME);
        my $childCategoryVector = $!jf_categoryInterface.getChildNodes_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3((JR.s('Number Of Children: ') ~ JR.str($childCategoryVector.size_0())), self, 'toXmlNode');
        }
        my $size = $childCategoryVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $anyType = $childCategoryVector.get_1($i);
            my $categoryPropertiesInterface = Any;
            if (JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').isImplemented_2('CategoryPropertiesInterface', $anyType)) {
                $categoryPropertiesInterface = $anyType;
            } elsif (JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').isImplemented_2('CategoryInterface', $anyType)) {
                my $categoryInterface = $anyType;
                $categoryPropertiesInterface = $categoryInterface.getProperties_0();
            } else {
                my $isImpl = JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').viewAll_2(JR.getClass($anyType), JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s((JR.s("CategoryView found unknown object.\n") ~ JR.s('Show Testing:'))) ~ JR.s($isImpl))));
            }
            my $childCategoryNode = JR.c('org::allbinary::business::category::properties::CategoryPropertiesView').new.jinit_CategoryPropertiesView_1($categoryPropertiesInterface).toXmlNode_1($document);
            $node.appendChild_1($childCategoryNode);
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::category::CategoryView', org::allbinary::business::category::CategoryView);

