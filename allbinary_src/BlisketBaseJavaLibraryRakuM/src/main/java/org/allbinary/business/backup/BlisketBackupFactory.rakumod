# Generated Code Do Not Modify
# package org.allbinary.business.backup
use v6.d;
need JR;
need java::lang::Object;
my $jci_BlisketBackupFactory;
my $jsf_BlisketBackupFactory__instance = Any;

class org::allbinary::business::backup::BlisketBackupFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_directory is rw = Any;

    submethod TWEAK() { $jci_BlisketBackupFactory or org::allbinary::business::backup::BlisketBackupFactory.jclinit; }

    method jclinit() {
        return if $jci_BlisketBackupFactory;
        $jci_BlisketBackupFactory = True;
        $jsf_BlisketBackupFactory__instance = JR.c('org::allbinary::business::backup::BlisketBackupFactory').new.jinit_BlisketBackupFactory_0();
    }
    method jsget_instance() is rw { $jci_BlisketBackupFactory or org::allbinary::business::backup::BlisketBackupFactory.jclinit; $jsf_BlisketBackupFactory__instance }

    method initFields_BlisketBackupFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        self;
    }

    method jinit_BlisketBackupFactory_0() {
        self.jinit_Object_0();
        self.initFields_BlisketBackupFactory();
        self;
    }
    method getInstance_0() {
        $jci_BlisketBackupFactory or org::allbinary::business::backup::BlisketBackupFactory.jclinit;
        return $jsf_BlisketBackupFactory__instance;
    }
    method getFileBasicArrayList_1($pathString is copy) {
        my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($pathString, $!jf_stringUtil.jf_EMPTY_STRING);
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($path);
        return $!jf_directory.search_2($file, True);
    }
    method backup_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'backup()');
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH);
            my $backupPath = $stringBuffer.toString_0();
            my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($backupPath, $!jf_stringUtil.jf_EMPTY_STRING);
            my $fileBasicArrayList = self.getFileBasicArrayList_1($backupPath);
            self.backup_2($fileBasicArrayList, (JR.s($path.toFileSystemString_0()) ~ JR.s('backup.zip')));
            CATCH { default {
                my $jcaughtN74352 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74352, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74352;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
                } else {
                    JR.throw($jcaughtN74352);
                }
            } }
        }
    }
    method backupViews_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'backupViews()');
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH);
            my $backupPath = $stringBuffer.toString_0();
            my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($backupPath, $!jf_stringUtil.jf_EMPTY_STRING);
            my $fileBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $storeFrontsEntity = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0();
            my $size = $storeFrontNamesBasicArrayList.size_0();
            my $nextStore = Any;
            my $viewsPath = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index);
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_VIEWS_PATH);
                $stringBuffer.append_1($nextStore);
                $viewsPath = $stringBuffer.toString_0();
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Backup Store Views: ');
                $stringBuffer.append_1($nextStore);
                $stringBuffer.append_1(' from: ');
                $stringBuffer.append_1($viewsPath);
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, 'backupViews()');
                $fileBasicArrayList.addAllList_1(self.getFileBasicArrayList_1($viewsPath));
            }
            }
            self.backup_2($fileBasicArrayList, (JR.s($path.toFileSystemString_0()) ~ JR.s('backupViews.zip')));
            CATCH { default {
                my $jcaughtN74868 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74868, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74868;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'backupViews()', $e);
                } else {
                    JR.throw($jcaughtN74868);
                }
            } }
        }
    }
    method backupResources_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'backupResources()');
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH);
            my $backupPath = $stringBuffer.toString_0();
            my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($backupPath, $!jf_stringUtil.jf_EMPTY_STRING);
            my $fileBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $storeFrontsEntity = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0();
            my $size = $storeFrontNamesBasicArrayList.size_0();
            my $nextStore = Any;
            my $storeFrontInterface = Any;
            my $resourcesPath = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index);
                $storeFrontInterface = $storeFrontsEntity.getStoreFrontInterface_1($nextStore);
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0());
                $stringBuffer.append_1($storeFrontInterface.getCategoryPath_0());
                $resourcesPath = $stringBuffer.toString_0();
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1('Backup Store Resrouces: ');
                $stringBuffer.append_1($nextStore);
                $stringBuffer.append_1(' from: ');
                $stringBuffer.append_1($resourcesPath);
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, 'backupResources()');
                $fileBasicArrayList.addAllList_1(self.getFileBasicArrayList_1($resourcesPath));
            }
            }
            self.backup_2($fileBasicArrayList, (JR.s($path.toFileSystemString_0()) ~ JR.s('backupResources.zip')));
            CATCH { default {
                my $jcaughtN76191 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76191, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76191;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'backupResources()', $e);
                } else {
                    JR.throw($jcaughtN76191);
                }
            } }
        }
    }
    method backupJsps_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'backupJsps()');
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_BACKUP_PATH);
            my $backupPath = $stringBuffer.toString_0();
            my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($backupPath, $!jf_stringUtil.jf_EMPTY_STRING);
            my $fileBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $storeFrontsEntity = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0();
            my $storeFrontNamesBasicArrayList = $storeFrontsEntity.getStoreFrontNames_0();
            my $size = $storeFrontNamesBasicArrayList.size_0();
            my $nextStore = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $nextStore = $storeFrontNamesBasicArrayList.get_1($index);
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Backup Store Jsps: ') ~ JR.s($nextStore)), self, 'backupJsps()');
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
                $stringBuffer.append_1($nextStore);
                $fileBasicArrayList.addAllList_1(self.getFileBasicArrayList_1($stringBuffer.toString_0()));
            }
            }
            self.backup_2($fileBasicArrayList, (JR.s($path.toFileSystemString_0()) ~ JR.s('backupJsps.zip')));
            CATCH { default {
                my $jcaughtN77585 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77585, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77585;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'backupJsps()', $e);
                } else {
                    JR.throw($jcaughtN77585);
                }
            } }
        }
    }
    method backup_2($fileBasicArrayList is copy, $zipFile is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1('ZipFile: ');
            $stringBuffer.append_1($zipFile);
            $stringBuffer.append_1(' BasicArrayList: ');
            $stringBuffer.appendint_1($fileBasicArrayList.size_0());
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Creating Backup Zip File: ') ~ JR.s($stringBuffer.toString_0())), self, 'backup()');
            JR.c('org::allbinary::logic::io::file::zip::ZipFileUtil').getInstance_0().create_2($zipFile, $fileBasicArrayList);
            $!jf_logUtil.putF_3('Created Backup Zip File', self, 'backup()');
            CATCH { default {
                my $jcaughtN78651 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78651, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78651;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
                } else {
                    JR.throw($jcaughtN78651);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::backup::BlisketBackupFactory', org::allbinary::business::backup::BlisketBackupFactory);

