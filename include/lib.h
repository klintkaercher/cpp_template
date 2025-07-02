#pragma once

#include <memory>
#include <optional>
#include <stdint.h>
#include <string>
#include <vector>

namespace MyProject {
using u8    = uint8_t;
using u16   = uint16_t;
using u32   = uint32_t;
using u64   = uint64_t;
using usize = uint64_t;

using i8  = int8_t;
using i16 = int16_t;
using i32 = int32_t;
using i64 = int64_t;

using String  = std::string;
using StringV = std::string_view;

template <typename T>
using Vec = std::vector<T>;

template <typename T>
using Option = std::optional<T>;

using std::make_optional;

template <typename T>
using SPtr = std::shared_ptr<T>;
using std::make_shared;

template <typename T>
using UPtr = std::unique_ptr<T>;
using std::make_unique;

using std::literals::string_literals::operator""s;

int add(int, int);
} // namespace MyProject
