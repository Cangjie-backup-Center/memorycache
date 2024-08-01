// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestMemoryCache{
    @TestCase
    func L2_Test_MemoryCache_getCapacity_01(): Unit {
        var flag=0
        try{
            MemoryCache(0)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
         @Assert(flag,1)
    }
    @TestCase
    func L2_Test_MemoryCache_getCapacity_02(): Unit {
        var flag=0
        try{
            MemoryCache(Int64.Min)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
         @Assert(flag,1)
    }
    @TestCase
    func L2_Test_MemoryCache_setcapacity_01(): Unit {
        var mc= MemoryCache(56)
        var flag=0
        try{
            mc.setcapacity(0)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L2_Test_MemoryCache_setcapacity_02(): Unit {
        var mc= MemoryCache(56)
        var flag=0
        try{
            mc.setcapacity(Int64.Min)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
}