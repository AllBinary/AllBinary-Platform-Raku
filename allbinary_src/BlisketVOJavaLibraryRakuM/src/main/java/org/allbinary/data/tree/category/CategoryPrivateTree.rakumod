# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
use v6.d;
need JR;
need java::lang::Object;
my $jci_CategoryPrivateTree;

class org::allbinary::data::tree::category::CategoryPrivateTree is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_categoryFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_CategoryPrivateTree or org::allbinary::data::tree::category::CategoryPrivateTree.jclinit; }

    method jclinit() {
        return if $jci_CategoryPrivateTree;
        $jci_CategoryPrivateTree = True;
    }

    method initFields_CategoryPrivateTree() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CategoryPrivateTree_1($categoryFactoryInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CategoryPrivateTree();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3($commonStrings.jf_START, self, 'CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)');
        }
        $!jf_categoryFactoryInterface = $categoryFactoryInterface;
        self;
    }
    method save_1($categoryInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Saving Category File: ') ~ JR.str($categoryInterface.getFilePath_0())), self, 'save()');
        }
        my $document = JR.c('org::allbinary::business::category::CategoryComponent').new.jinit_CategoryComponent_1($categoryInterface).toXmlDoc_0();
        my $cryptFileWriter = JR.c('org::allbinary::logic::control::crypt::file::CryptFileWriter').new.jinit_CryptFileWriter_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ENCRYPTED_EXTENSION);
        $cryptFileWriter.write_2($categoryInterface.getFilePath_0(), $document);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3('end', self, 'save()');
        }
    }
    method delete_1($categoryInterface is copy) {
        if ($categoryInterface.isLeaf_0()) {
            my $categoryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($categoryInterface.getFilePath_0());
            if ($categoryFile.delete_0()) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                    $!jf_logUtil.putF_3((JR.s('Removed: ') ~ JR.str($categoryInterface.getFilePath_0())), self, 'delete(CategoryInterface)');
                }
            }
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3('Not a leaf unable to remove', self, 'delete(CategoryInterface)');
            }
        }
    }
}


JR.register('org::allbinary::data::tree::category::CategoryPrivateTree', org::allbinary::data::tree::category::CategoryPrivateTree);

