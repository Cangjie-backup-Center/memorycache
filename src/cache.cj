/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package memorycache

public interface Cache {
    func get(key: String): Option<String>
    
    func put(key: String, value: String): Unit
}