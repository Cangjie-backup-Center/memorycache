/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package memorycache

import std.collection.*

public class CustomMap<K, V> where K <: Hashable & Equatable<K> {
    private var map: HashMap<K, V> = HashMap<K, V>()

    public func getFirstKey(): K {
        return this.map.keys().iterator().next().getOrThrow()
    }

    public func hasKey(k: K): Bool {
        return this.map.contains(k)
    }

    public func each(fn: (K, V) -> Unit) {
        for ((k, v) in this.map) {
            fn(k, v)
        }
    }

    protected func put(key: K, value: V) {
        this.map.add(key, value)
    }

    protected func putAll(elements: HashMap<K, V>) {
        this.map.add(all: elements)
    }

    public func get(key: K): ?V {
        this.map.get(key)
    }

    public func isEmpty(): Bool {
        this.map.isEmpty()
    }

    public func remove(key: K): Bool {
        if (this.map.remove(key).isSome()) {
            return true
        }
        return false
    }

    public func size(): Int64 {
        this.map.size
    }

    public func clear() {
        this.map.clear()
    }

    public func keys(): EquatableCollection<K> {
        this.map.keys()
    }
}
