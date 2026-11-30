# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_TransformInfoRequestHelper;

class taghelpers::transform::info::TransformInfoRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_TransformInfoRequestHelper or taghelpers::transform::info::TransformInfoRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoRequestHelper;
        $jci_TransformInfoRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_TransformInfoRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoRequestHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_TransformInfoRequestHelper();
        $!jf_transformInfoInterface = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreNoManipulation').new.jinit_TransformInfoHttpStoreNoManipulation_2($propertiesHashMap, $pageContext);
        self;
    }
    method update_0() {
        {
            my $success = 'Updated Successfully';
            my $hashMapData = $!jf_transformInfoInterface.toHashMap_0();
            JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().update_1($hashMapData);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN70757 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70757, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70757;
            my $error = 'Failed to update storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70757);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $success = 'Added TransformInfo Successfully';
            my $values = $!jf_transformInfoInterface.toVector_0();
            JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71225 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71225, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71225;
            my $error = 'Failed to add storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71225);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Delete Successfully';
            JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder').getInstance_0().delete_1($!jf_transformInfoInterface.getKey_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71693 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71693, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71693;
            my $error = 'Failed to delete storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71693);
                }
            } }
        }
    }
}


JR.register('taghelpers::transform::info::TransformInfoRequestHelper', taghelpers::transform::info::TransformInfoRequestHelper);

