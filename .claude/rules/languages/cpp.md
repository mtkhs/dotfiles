---
paths:
  - "**/*.{c,cc,cpp,cxx,h,hpp}"
  - "**/CMakeLists.txt"
---

# C++ ルール

- 64bit ターゲット。Windows は Visual Studio 2022、Linux は GCC か Clang
- CMake で管理する。`src/`（ソース）・`include/`（ヘッダ）・`CMakeLists.txt`

```powershell
# Windows
cmake -B build -G "Visual Studio 17 2022" -A x64
cmake --build build --config Release
```

```bash
# Linux
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

- スマートポインタ（`std::unique_ptr`・`std::shared_ptr`）を優先する。`new`/`delete` を直接使う時は、対応を確認する
- エラーは関数の戻り値（エラーコード）で返す
- ヘッダには `#ifndef HEADER_NAME_H` 形式のインクルードガードを付ける
