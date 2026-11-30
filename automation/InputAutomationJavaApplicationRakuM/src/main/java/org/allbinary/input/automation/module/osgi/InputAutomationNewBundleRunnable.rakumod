# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
my $jci_InputAutomationNewBundleRunnable;
my $jsf_InputAutomationNewBundleRunnable__FILE = 'file:';
my $jsf_InputAutomationNewBundleRunnable__JAR_DIR_PROP = 'org.knopflerfish.gosg.jars';
my $jsf_InputAutomationNewBundleRunnable__INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH = 'ia/auto';
my $jsf_InputAutomationNewBundleRunnable__MODULES_START_LEVEL = 8;

class org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable is java::lang::Object does org::allbinary::thread::RunnableInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_inputAutomationBundleActivator is rw = Any;
    has $.jf_running is rw = False;
    has $.jf_fileBasicArrayList is rw = Any;

    submethod TWEAK() { $jci_InputAutomationNewBundleRunnable or org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationNewBundleRunnable;
        $jci_InputAutomationNewBundleRunnable = True;
    }
    method jsget_FILE() is rw { $jci_InputAutomationNewBundleRunnable or org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable.jclinit; $jsf_InputAutomationNewBundleRunnable__FILE }
    method jsget_JAR_DIR_PROP() is rw { $jci_InputAutomationNewBundleRunnable or org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable.jclinit; $jsf_InputAutomationNewBundleRunnable__JAR_DIR_PROP }
    method jsget_INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH() is rw { $jci_InputAutomationNewBundleRunnable or org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable.jclinit; $jsf_InputAutomationNewBundleRunnable__INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH }
    method jsget_MODULES_START_LEVEL() is rw { $jci_InputAutomationNewBundleRunnable or org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable.jclinit; $jsf_InputAutomationNewBundleRunnable__MODULES_START_LEVEL }

    method initFields_InputAutomationNewBundleRunnable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationNewBundleRunnable_1($inputAutomationBundleActivator is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationNewBundleRunnable();
        $!jf_inputAutomationBundleActivator = $inputAutomationBundleActivator;
        $!jf_fileBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method setThread_1($thread is copy) {
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method updateModules_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'updateModules');
        my $list = self.findNewModules_0();
        my $size = $list.size_0();
        my $bundle = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $bundle = self.install_1($list.get_1($index));
            if ((($bundle).defined)) {
                $bundle.start_1($jsf_InputAutomationNewBundleRunnable__MODULES_START_LEVEL);
            }
        }
        }
    }
    method getAllJarSymbolicNameHashMap_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getAllJarSymbolicNameHashMap');
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $jarFileBasicArrayList = self.getJarModuleFileBasicArrayList_0();
        $!jf_logUtil.putF_3((JR.s('Jar Module Files: ') ~ JR.str($jarFileBasicArrayList)), self, 'getAllJarSymbolicNameHashMap');
        my $size = $jarFileBasicArrayList.size_0();
        my $file = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $file = $jarFileBasicArrayList.get_1($index);
            if ((!$file.isDirectory_0())) {
                my $fileInputStream = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($file);
                my $jarInputStream = JR.c('java::util::jar::JarInputStream').new.jinit_JarInputStream_1($fileInputStream);
                my $manifest = $jarInputStream.getManifest_0();
                if ((!($manifest).defined)) {
                } else {
                    my $symbolicName = $manifest.getMainAttributes_0().getValue_1(JR.c('org::osgi::framework::Constants_jstatics').jsget_BUNDLE_SYMBOLICNAME);
                    if ((($symbolicName).defined)) {
                        $hashMap.put_2($symbolicName, JR.c('java::net::URL').new.jinit_URL_1((JR.s($jsf_InputAutomationNewBundleRunnable__FILE) ~ JR.s($file.getAbsolutePath_0()))));
                    }
                }
            }
        }
        }
        return $hashMap;
    }
    method getJarModuleFileBasicArrayList_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getJarModuleFileBasicArrayList');
        my $baseJarPath = JR.c('java::lang::System').getProperty_1($jsf_InputAutomationNewBundleRunnable__JAR_DIR_PROP);
        if ($baseJarPath.startsWith_1($jsf_InputAutomationNewBundleRunnable__FILE)) {
            $baseJarPath = $baseJarPath.substring_1($jsf_InputAutomationNewBundleRunnable__FILE.length_0());
        }
        my $jarFileFilter = JR.c('org::allbinary::logic::io::file::filter::BasicFileFilterUtil').getInstance_1('.jar');
        my $path = (JR.s($baseJarPath) ~ JR.s($jsf_InputAutomationNewBundleRunnable__INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH));
        $!jf_logUtil.putF_3((JR.s('Path: ') ~ JR.s($path)), self, 'getJarModuleFileBasicArrayList');
        my $file = JR.c('java::io::File').new.jinit_File_1($path);
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('File: ') ~ JR.s($file.getAbsolutePath_0()))) ~ JR.s(' isDirectory: '))) ~ JR.str($file.isDirectory_0())), self, 'getJarModuleFileBasicArrayList');
        return JR.c('org::allbinary::logic::io::file::directory::SubDirectory').getInstance_0().search_2($jarFileFilter, JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFile_1($file));
    }
    method getInstalledJarSymbolicNameBasicArrayList_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getInstalledJarSymbolicNameBasicArrayList');
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $bundleContext = JR.c('bundle::input::automation::InputAutomationBundleActivator').getBundleContext_0();
        my $bundleArray = $bundleContext.getBundles_0();
        if ((($bundleArray).defined)) {
            $!jf_logUtil.putF_3((JR.s('bundleArray: ') ~ JR.str($bundleArray.elems)), self, 'getInputAutomationModuleServices');
            {
                my $index = 0;
                loop (; ($index < $bundleArray.elems); JR.inc('INT', $index, 1)) {
                my $bundle = $bundleArray[$index];
                $vector.add_1($bundle.getSymbolicName_0());
            }
            }
        }
        return $vector;
    }
    method isInstalled_1($symbolicName is copy) {
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($symbolicName)), self, 'isInstalled');
        my $list = self.getInstalledJarSymbolicNameBasicArrayList_0();
        my $size = $list.size_0();
        my $nextSymbolicName = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextSymbolicName = $list.get_1($index);
            if (($nextSymbolicName.compareTo_1($symbolicName) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    method findNewModules_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'findNewModules');
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $hashMap = self.getAllJarSymbolicNameHashMap_0();
        $!jf_logUtil.putF_3((JR.s('All: ') ~ JR.str($hashMap)), self, 'findNewModules');
        my $set = $hashMap.keySet_0();
        my $symbolicNameArray = $set.toArray_0();
        my $size = $symbolicNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $symbolicName = $symbolicNameArray[$index];
            if ((!self.isInstalled_1($symbolicName))) {
                $vector.add_1($hashMap.get_1($symbolicName));
            }
        }
        }
        return $vector;
    }
    method install_1($url is copy) {
        $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.str($url)), self, 'install');
        my $bundleContext = JR.c('bundle::input::automation::InputAutomationBundleActivator').getBundleContext_0();
        return $bundleContext.installBundle_1($url.toString_0());
    }
    method run_0() {
        {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_RUN);
            self.setRunning_1(True);
            my $timeHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(1000);
            while (self.isRunning_0()) {
                $timeHelper.setStartTimeTNT_0();
                $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_ELAPSED) ~ JR.str($timeHelper.getElapsedTNT_0())), self, $!jf_commonStrings.jf_RUN);
                self.updateModules_0();
                last;
            }
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_END, self, $!jf_commonStrings.jf_RUN);
            CATCH { default {
                my $jcaughtN77095 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77095, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77095;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_RUN, $e);
                } else {
                    JR.throw($jcaughtN77095);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable', org::allbinary::input::automation::module::osgi::InputAutomationNewBundleRunnable);

