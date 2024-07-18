// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import memorycache.*
import std.collection.*

main(): Int64 {
    let tester = CustomMapTest()
    var test = tester.asTestSuite()
    test.runTests()
    0
}

@Test
public class CustomMapTest {
    @TestCase
    public func testeach(): Unit {
        var map = CustomMap<String, String>();
        var flag = false
        map.put("key", "val")
        try {
            map.each(each)
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag,true)
        println("ok")
    }

    @TestCase
    public func testSize(): Unit {
        var map = CustomMap<String, String>();
        var flag = false
        map.put("key", "key")
        map.put("key2", "val")
        @Assert(map.size(),2)
        println("ok")
    }

    @TestCase
    public func tesisEmpty(): Unit {
        var map = CustomMap<String, String>();
        map.put("key", "key")
        @Assert(map.isEmpty(),false)
        println(true)
    }

    @TestCase
    public func tesisputAll(): Unit {
        var hashmap = HashMap<String, String>()
        hashmap.put("key", "key")
        var map = CustomMap<String, String>();
        map.putAll(hashmap)
        @Assert(map.isEmpty(),false)
        println(true)
    }

    @TestCase
    public func tesisget(): Unit {
        var hashmap = HashMap<String, String>()
        hashmap.put("key", "val")
        var map = CustomMap<String, String>();
        map.putAll(hashmap)
        var res = map.get("key")
        @Assert(res.getOrThrow(),"val")
        println(true)
    }

    @TestCase
    public func testclear(): Unit {
        var hashmap = HashMap<String, String>()
        hashmap.put("key", "val")
        var map = CustomMap<String, String>();
        map.putAll(hashmap)
        map.clear()
        @Assert(map.keys().size,0)
        println(true)
    }
}

func each(k: String, v: String) {
    if (k == "key" && v == "val") {
        throw Exception("each")
    }
}
