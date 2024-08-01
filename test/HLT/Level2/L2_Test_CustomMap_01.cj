// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestCustomMap{
    @TestCase
    func L2_Test_CustomMap_getFirstKey_01(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        var flag=0
        try{
            re.getFirstKey()
        }catch(e:NoneValueException) {
            flag=1
        }
        @Assert(flag,1)
    }
}