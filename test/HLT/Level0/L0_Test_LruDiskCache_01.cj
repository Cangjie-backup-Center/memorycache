// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestLruDiskCache{
    @TestCase
    func L0_Test_LruDiskCache_01(): Unit {
        var ldc= LruDiskCache()
        ldc["LruDiskCache-set01-01","4342"]
        var re=ldc.get("LruDiskCache-set01-01")
        var exp_re="4342".toArray()
        @Assert(re,exp_re)
    }
    @TestCase
    func L0_Test_LruDiskCache_02(): Unit {
        var ldc= LruDiskCache()
        ldc.set("LruDiskCache-remove-01","3123")
        ldc.remove("LruDiskCache-remove-01")
        var re=ldc.get("key-remove-01")
        @Assert(re,"".toArray())
    }
}