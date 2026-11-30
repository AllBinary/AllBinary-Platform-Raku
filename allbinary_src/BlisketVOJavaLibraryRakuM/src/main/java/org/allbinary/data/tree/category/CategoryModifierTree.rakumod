# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::category::CategoryPrivateTree;
need org::allbinary::data::tree::category::CategoryModifierTreeInterface;
my $jci_CategoryModifierTree;

class org::allbinary::data::tree::category::CategoryModifierTree is org::allbinary::data::tree::category::CategoryPrivateTree does org::allbinary::data::tree::category::CategoryModifierTreeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_directory is rw = Any;

    submethod TWEAK() { $jci_CategoryModifierTree or org::allbinary::data::tree::category::CategoryModifierTree.jclinit; }

    method jclinit() {
        return if $jci_CategoryModifierTree;
        $jci_CategoryModifierTree = True;
        org::allbinary::data::tree::category::CategoryPrivateTree.jclinit;
    }

    method initFields_CategoryModifierTree() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        self;
    }
    method jinit_CategoryModifierTree_1($categoryFactoryInterface is copy) {
        self.jinit_CategoryPrivateTree_1($categoryFactoryInterface);
        self.initFields_CategoryModifierTree();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)');
        }
        self;
    }
    method insert_2($parentCategoryInterface is copy, $newChildCategoryInterface is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                $!jf_logUtil.putF_3('Inserting', self, 'insert()');
            }
            if ($parentCategoryInterface.isValid_0().booleanValue_0()) {
                $parentCategoryInterface.addChild_1($newChildCategoryInterface);
                my $directoryToBeCreatedAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s($newChildCategoryInterface.getRootFilePath_0().toString_0()) ~ JR.s($newChildCategoryInterface.getPath_0().toString_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                $!jf_directory.create_1($directoryToBeCreatedAbPath);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
                    $!jf_logUtil.putF_3('Saving', self, 'insert()');
                }
                self.save_1($parentCategoryInterface);
                self.save_1($newChildCategoryInterface);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Will Not Add Null Category'));
            }
            CATCH { default {
                my $jcaughtN69747 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69747, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69747;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, 'insert', $e);
            }
                } else {
                    JR.throw($jcaughtN69747);
                }
            } }
        }
    }
    method delete_2($parentCategoryInterface is copy, $existingChildCategoryInterface is copy) {
        {
            if ($parentCategoryInterface.isValid_0().booleanValue_0()) {
                $parentCategoryInterface.addChild_1($existingChildCategoryInterface);
                my $directoryToBeDeletedAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s($existingChildCategoryInterface.getRootFilePath_0().toString_0()) ~ JR.s($existingChildCategoryInterface.getPath_0().toString_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                self.delete_1($existingChildCategoryInterface);
                $parentCategoryInterface.removeChild_1($existingChildCategoryInterface);
                self.save_1($parentCategoryInterface);
                $!jf_directory.remove_1($directoryToBeDeletedAbPath);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Will Not Add Null Category'));
            }
            CATCH { default {
                my $jcaughtN70477 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70477, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70477;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_FAILURE, self, $!jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN70477);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::category::CategoryModifierTree', org::allbinary::data::tree::category::CategoryModifierTree);

