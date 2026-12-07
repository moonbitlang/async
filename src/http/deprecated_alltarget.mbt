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
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with ToJson::{to_json}

///|
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with Eq::{not_equal, equal}

///|
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with Compare::{
  lt as op_lt,
  le as op_le,
  ge as op_ge,
  compare,
  gt as op_gt,
}

///|
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with Debug::{to_repr}

///|
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with Show::{output}

///|
#deprecated
#doc(hidden)
pub extend CaseInsensitiveString with Hash::{hash, hash_combine}
