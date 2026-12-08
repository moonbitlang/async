// Copyright 2025 International Digital Economy Academy
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

///|
#cfg(platform="windows")
test "empty env block is terminated" {
  // Hand the allocator a dirty block of the size used for an empty environment.
  let dirty = @c_buffer.Buffer::new(4)
  dirty.blit_from_bytes(src=Bytes::make(4, b'\xff'), len=4)
  dirty.free()
  let env = OsEnv::new(0)
  defer env.0.free()
  for i in 0..<4 {
    assert_eq(env.0.get(i), b'\x00')
  }
}
