// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestDiskCacheEntry{
    @TestCase
    func L0_Test_DiskCacheEntry_getName_01(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(15)
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap().get("key-getCacheMap-03").getOrThrow()
        @Assert(re.getName(),"key-getCacheMap-03")
    }
    @TestCase
    func L0_Test_DiskCacheEntry_getSize_05(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(15)
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap().get("key-getCacheMap-03").getOrThrow()
        @Assert(re.getSize(),6)
    }
    @TestCase
    func L0_Test_DiskCacheEntry_toString_09(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(15)
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap().get("key-getCacheMap-03").getOrThrow()
        @Assert(re.toString(),"${re.getName()} - ${re.getSize()}")
    }
}