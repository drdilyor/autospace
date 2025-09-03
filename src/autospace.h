/*
 * SPDX-FileCopyrightText: 2021~2021 CSSlayer <wengxt@gmail.com>
 *
 * SPDX-License-Identifier: BSD-3-Clause
 *
 */
#ifndef _AUTOSPACE_AUTOSPACE_H_
#define _AUTOSPACE_AUTOSPACE_H_

#include <fcitx/addonfactory.h>
#include <fcitx/inputmethodengine.h>

class AutospaceEngine : public fcitx::InputMethodEngineV2 {
    void keyEvent(const fcitx::InputMethodEntry &entry,
                  fcitx::KeyEvent &keyEvent) override;
};

class AutospaceEngineFactory : public fcitx::AddonFactory {
    fcitx::AddonInstance *create(fcitx::AddonManager *manager) override {
        FCITX_UNUSED(manager);
        return new AutospaceEngine;
    }
};

#endif // _AUTOSPACE_AUTOSPACE_H_
