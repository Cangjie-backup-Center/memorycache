// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*
@Test
public class TestLruDiskCache{
    @TestCase
    func L1_Test_LruDiskCache_getMaxSize_01(): Unit {
        var ldc= LruDiskCache()
        var expPath=3 * 1024 * 1024
        @Assert(ldc.getMaxSize(),expPath)
    }
    @TestCase
    func L1_Test_LruDiskCache_getMaxSize_02(): Unit {
        var ldc= LruDiskCache(maxSize:1024)
        var expPath=1024
        @Assert(ldc.getMaxSize(),expPath)
    }
    @TestCase
    func L1_Test_LruDiskCache_contains_01(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.contains("")
        @Assert(re,false)
    }
    @TestCase
    func L1_Test_LruDiskCache_contains_02(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-contains-01","3123")
        var re=ldc.contains("key-contains-01")
        @Assert(re,true)
    }
    @TestCase
    func L1_Test_LruDiskCache_contains_03(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.contains("key-contains-02")
        @Assert(re,false)
    }
    @TestCase
    func L1_Test_LruDiskCache_contains_04(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc.set("key-contains-03","")
            var re=ldc.contains("key-contains-03")
            @Assert(re,true)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L1_Test_LruDiskCache_get_01(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.get("")
        @Assert(re,"".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_get_02(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-get-01","3123")
        var re=ldc.get("key-get-01")
        @Assert(re,"3123".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_get_03(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.get("key-get-02")
        @Assert(re,"".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_get_04(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc.set("key-get-03","")
            var re=ldc.get("key-get-03")
            @Assert(re,"".toArray())
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L1_Test_LruDiskCache_getCacheMap_01(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.hasKey("key-getCacheMap-02"),false)
    }
    @TestCase
    func L1_Test_LruDiskCache_getCacheMap_02(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(15)
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.hasKey("key-getCacheMap-03"),true)
        @Assert(re.hasKey("key-getCacheMap-04"),true)
    }
    @TestCase
    func L1_Test_LruDiskCache_getPath_01(): Unit {
        var ldc= LruDiskCache()
        var path=ldc.getPath()
        var expPath="./cache/LruDiskCache/"
        @Assert(path,expPath)
    }
    @TestCase
    func L1_Test_LruDiskCache_getPath_02(): Unit {
        @Assert(File.exists("./shanxi"),false)
        var ldc= LruDiskCache(path:"./shanxi")
        var path=ldc.getPath()
        var expPath="./shanxi/"
        @Assert(path,expPath)
    }
   @TestCase
    func L1_Test_LruDiskCache_getPath_03(): Unit {
        var ldc= LruDiskCache(path:"./shanxi")
        var path=ldc.getPath()
        var expPath="./shanxi/"
        @Assert(path,expPath)
    }
    @TestCase
    func L1_Test_LruDiskCache_getSize_01(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getSize()
        @Assert(re,0)
    }
    @TestCase
    func L1_Test_LruDiskCache_getSize_02(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-get-01","3123")
        var re=ldc.getSize()
        @Assert(re,4)
    }
    @TestCase
    func L1_Test_LruDiskCache_getSize_03(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getSize()
        @Assert(re,0)
    }
    @TestCase
    func L1_Test_LruDiskCache_getSize_04(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc.set("key-get-03","")
            var re=ldc.getSize()
            @Assert(re,0)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L1_Test_LruDiskCache_operator01_02(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc["LruDiskCache-operator01-01",""]
            var re=ldc.get("LruDiskCache-operator01-01")
            var exp_re="".toArray()
            @Assert(re,exp_re)
            @Assert(re,"".toArray())
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }

    @TestCase
    func L1_Test_LruDiskCache_operator01_04(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc["LruDiskCache-operator01-08","3123"]
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-operator01-08")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-operator01-08",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),"3123".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_operator01_05(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc["LruDiskCache-operator01-03","1"]
        ldc["LruDiskCache-operator01-04","2"]
        ldc["LruDiskCache-operator01-05","3"]
        ldc["LruDiskCache-operator01-06","4"]
        ldc.set("LruDiskCache-operator01-07","5")
        @Assert(ldc.get("LruDiskCache-operator01-03"),"".toArray())
        @Assert(ldc.get("LruDiskCache-operator01-04"),"2".toArray())
        @Assert(ldc.get("LruDiskCache-operator01-05"),"3".toArray())
        @Assert(ldc.get("LruDiskCache-operator01-06"),"4".toArray())
        @Assert(ldc.get("LruDiskCache-operator01-07"),"5".toArray())
    }

    @TestCase
    func L1_Test_LruDiskCache_operator01_06(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc["LruDiskCache-operator01-09","3123"]
        ldc["LruDiskCache-operator01-10","3124"]
        var re=ldc.get("LruDiskCache-operator01-09")
        var exp_re="3124".toArray()
        @Assert(re,"".toArray())
        re=ldc.get("LruDiskCache-operator01-10")
        @Assert(re,exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_operator01_07(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(6)
        ldc["LruDiskCache-operator01-11","3123"]
        ldc["LruDiskCache-operator01-11","31"]
        var re=ldc.get("LruDiskCache-operator01-11")
        var exp_re="312331".toArray()
        @Assert(re,exp_re)
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-operator01-11")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-operator01-11",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_operator02_02(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc["LruDiskCache-operator02-01","".toArray()]
            var re=ldc.get("LruDiskCache-operator02-01")
            var exp_re="".toArray()
            @Assert(re,exp_re)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }

    @TestCase
    func L1_Test_LruDiskCache_operator02_04(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc["LruDiskCache-operator02-08","3123".toArray()]
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-operator02-08")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-operator02-08",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),"3123".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_operator02_05(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc["LruDiskCache-operator02-03","1".toArray()]
        ldc["LruDiskCache-operator02-04","2".toArray()]
        ldc["LruDiskCache-operator02-05","3".toArray()]
        ldc["LruDiskCache-operator02-06","4".toArray()]
        ldc.set("LruDiskCache-operator02-07","5".toArray())
        @Assert(ldc.get("LruDiskCache-operator02-03"),"".toArray())
        @Assert(ldc.get("LruDiskCache-operator02-04"),"2".toArray())
        @Assert(ldc.get("LruDiskCache-operator02-05"),"3".toArray())
        @Assert(ldc.get("LruDiskCache-operator02-06"),"4".toArray())
        @Assert(ldc.get("LruDiskCache-operator02-07"),"5".toArray())
    }

    @TestCase
    func L1_Test_LruDiskCache_operator02_06(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc["LruDiskCache-operator02-09","3123".toArray()]
        ldc["LruDiskCache-operator02-10","3124".toArray()]
        var re=ldc.get("LruDiskCache-operator02-09")
        var exp_re="3124".toArray()
        @Assert(re,"".toArray())
        re=ldc.get("LruDiskCache-operator02-10")
        @Assert(re,exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_operator02_07(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(6)
        ldc["LruDiskCache-operator02-11","3123".toArray()]
        ldc["LruDiskCache-operator02-11","31".toArray()]
        var re=ldc.get("LruDiskCache-operator02-11")
        var exp_re="312331".toArray()
        @Assert(re,exp_re)
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-operator02-11")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-operator02-11",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_remove_01(): Unit {
        var ldc= LruDiskCache()
        ldc.remove("")
        var re=ldc.get("")
        @Assert(re,"".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_remove_02(): Unit {
        var ldc= LruDiskCache()
        ldc.set("LruDiskCache-remove-01","3123")
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-remove-01")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-remove-01",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),"3123".toArray())
        ldc.remove("LruDiskCache-remove-01")
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-remove-01")),false)
        var re=ldc.get("key-remove-01")
        @Assert(re,"".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_remove_03(): Unit {
        var ldc= LruDiskCache()
        ldc.remove("LruDiskCache-remove-02")
        var re=ldc.get("LruDiskCache-remove-02")
        @Assert(re,"".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_set01_02(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc["LruDiskCache-set01-01",""]
            var re=ldc.get("LruDiskCache-set01-01")
            var exp_re="".toArray()
            @Assert(re,exp_re)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }

    @TestCase
    func L1_Test_LruDiskCache_set01_04(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc.set("LruDiskCache-set01-08","3123")
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-set01-08")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-set01-08",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),"3123".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_set01_05(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc.set("LruDiskCache-set01-03","1")
        ldc.set("LruDiskCache-set01-04","2")
        ldc.set("LruDiskCache-set01-05","3")
        ldc.set("LruDiskCache-set01-06","4")
        ldc.set("LruDiskCache-set01-07","5")

        @Assert(ldc.get("LruDiskCache-set01-03"),"".toArray())
        @Assert(ldc.get("LruDiskCache-set01-04"),"2".toArray())
        @Assert(ldc.get("LruDiskCache-set01-05"),"3".toArray())
        @Assert(ldc.get("LruDiskCache-set01-06"),"4".toArray())
        @Assert(ldc.get("LruDiskCache-set01-07"),"5".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_set01_06(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc.set("LruDiskCache-set01-09","3123".toArray())
        ldc.set("LruDiskCache-set01-10","3124".toArray())
        var re=ldc.get("LruDiskCache-set01-09")
        var exp_re="3124".toArray()
        re=ldc.get("LruDiskCache-set01-10")
        @Assert(re,exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_set01_07(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(6)
        ldc.set("LruDiskCache-set01-11","3123")
        ldc.set("LruDiskCache-set01-11","31")
        var re=ldc.get("LruDiskCache-set01-11")
        var exp_re="312331".toArray()
        @Assert(re,exp_re)
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-set01-11")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-set01-11",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_set02_02(): Unit {
        var ldc= LruDiskCache()
        var flag=0
        try {
            ldc["LruDiskCache-set02-01","".toArray()]
            var re=ldc.get("LruDiskCache-set02-01")
            var exp_re="".toArray()
            @Assert(re,exp_re)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("empty context value")){
                flag=1
            }
        }
        @Assert(flag,1)
    }

    @TestCase
    func L1_Test_LruDiskCache_set02_04(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc.set("LruDiskCache-set02-08","3123".toArray())
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-set02-08")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-set02-08",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),"3123".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_set02_05(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(4)
        ldc.set("LruDiskCache-set02-03","1".toArray())
        ldc.set("LruDiskCache-set02-04","2".toArray())
        ldc.set("LruDiskCache-set02-05","3".toArray())
        ldc.set("LruDiskCache-set02-06","4".toArray())
        ldc.set("LruDiskCache-set02-07","5".toArray())

        @Assert(ldc.get("LruDiskCache-set02-03"),"".toArray())
        @Assert(ldc.get("LruDiskCache-set02-04"),"2".toArray())
        @Assert(ldc.get("LruDiskCache-set02-05"),"3".toArray())
        @Assert(ldc.get("LruDiskCache-set02-06"),"4".toArray())
        @Assert(ldc.get("LruDiskCache-set02-07"),"5".toArray())
    }
    @TestCase
    func L1_Test_LruDiskCache_set02_06(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(5)
        ldc.set("LruDiskCache-set02-09","3123".toArray())
        ldc.set("LruDiskCache-set02-10","3124".toArray())
        var re=ldc.get("LruDiskCache-set02-09")
        var exp_re="3124".toArray()
        re=ldc.get("LruDiskCache-set02-10")
        @Assert(re,exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_set02_07(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(6)
        ldc.set("LruDiskCache-set02-11","3123".toArray())
        ldc.set("LruDiskCache-set02-11","31".toArray())
        var re=ldc.get("LruDiskCache-set02-11")
        var exp_re="312331".toArray()
        @Assert(re,exp_re)
        @Assert(File.exists(Path("./cache/LruDiskCache/LruDiskCache-set02-11")),true)
        var f=File("./cache/LruDiskCache/LruDiskCache-set02-11",OpenOption.Open(true,true))
        @Assert(f.readToEnd(),exp_re)
    }
    @TestCase
    func L1_Test_LruDiskCache_setMaxSize_04(): Unit {
        var ldc= LruDiskCache()
        ldc.setMaxSize(34)
        @Assert(ldc.getMaxSize(),34)
    }
}