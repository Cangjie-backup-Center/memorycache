// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestFifoCache{
    @TestCase
    func L2_Test_FifoCache_getCapacity_01(): Unit {
        var flag=0
        try{
             FifoCache(Int64.Min)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L2_Test_FifoCache_getCapacity_02(): Unit {
        var flag=0
        try{
             FifoCache(0)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L2_Test_FifoCache_setCapacity_01(): Unit {
        var fc= FifoCache(56)
        var flag=0
        try{
             fc.setCapacity(Int64.Min)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
    @TestCase
    func L2_Test_FifoCache_setCapacity_02(): Unit {
        var fc= FifoCache(56)
        var flag=0
        try{
             fc.setCapacity(0)
        }catch(e:MemoryCacheException){
            if(e.toString().contains("capacity must be greater than 0")){
                flag=1
            }
        }
        @Assert(flag,1)
    }
}