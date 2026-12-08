/*
* Copyright (c) 2017, The Linux Foundation. All rights reserved.
*
* Redistribution and use in source and binary forms, with or without
* modification, are permitted provided that the following conditions are
* met:
*     * Redistributions of source code must retain the above copyright
*       notice, this list of conditions and the following disclaimer.
*     * Redistributions in binary form must reproduce the above
*       copyright notice, this list of conditions and the following
*       disclaimer in the documentation and/or other materials provided
*       with the distribution.
*     * Neither the name of The Linux Foundation nor the names of its
*       contributors may be used to endorse or promote products derived
*       from this software without specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED "AS IS" AND ANY EXPRESS OR IMPLIED
* WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
* MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NON-INFRINGEMENT
* ARE DISCLAIMED.  IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS
* BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
* CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
* SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
* BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY,
* WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE
* OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN
* IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*/

/*
* Changes from Qualcomm Technologies, Inc. are provided under the following license:
* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
* SPDX-License-Identifier: BSD-3-Clause-Clear
*/

#include <utils/utils.h>
#include <private/hw_info_interface.h>

#ifndef TARGET_HEADLESS
#include "hw_info_drm.h"
#endif

#define __CLASS__ "HWInfoInterface"

namespace sdm {

std::map<uint32_t, std::pair<int32_t, HWInfoInterface*>> HWInfoInterface::instances_;

DisplayError HWInfoInterface::Create(HWInfoInterface **intf, uint32_t core_id) {
#ifndef TARGET_HEADLESS
  auto iter = instances_.find(core_id);
  if (iter != instances_.end() && iter->second.first > 0 && iter->second.second) {
    iter->second.first++;
    *intf = iter->second.second;
    return kErrorNone;
  }

  *intf = new HWInfoDRM(core_id);
#else
  *intf = nullptr;
#endif

  DisplayError error = kErrorNone;
  if (*intf) {
    error = (*intf)->Init();
    if (error != kErrorNone) {
      delete *intf;
      *intf = nullptr;
    }
  } else {
    error = kErrorCriticalResource;
  }

  if (*intf) {
    instances_[core_id] = std::make_pair(1, *intf);
  }

  return error;
}

DisplayError HWInfoInterface::Destroy(HWInfoInterface *intf, uint32_t core_id) {
  auto iter = instances_.find(core_id);
  int32_t ref_count = 0;
  if (iter != instances_.end()) {
    ref_count = iter->second.first - 1 >= 0 ? --(iter->second.first) : 0;
  }
  DLOGV("core %u refcount: %d", core_id, ref_count);

  if (!ref_count && intf) {
    delete intf;
    instances_.erase(core_id);
  }

  return kErrorNone;
}

}  // namespace sdm
