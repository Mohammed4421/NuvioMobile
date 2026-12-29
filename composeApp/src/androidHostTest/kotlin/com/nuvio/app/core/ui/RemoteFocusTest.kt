package com.nuvio.app.core.ui

import android.app.Application
import androidx.compose.foundation.layout.Row
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.input.InputMode
import androidx.compose.ui.input.InputModeManager
import androidx.compose.ui.platform.LocalInputModeManager
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.test.assertIsFocused
import androidx.compose.ui.test.assertIsNotFocused
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.performKeyInput
import androidx.compose.ui.test.pressKey
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.unit.LayoutDirection
import org.junit.Rule
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import kotlin.test.Test
import kotlin.test.assertFalse

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34], application = Application::class)
class RemoteFocusTest {
    @get:Rule val compose = createComposeRule()

    @Test fun arabic() = checkNavigation(LayoutDirection.Rtl, Key.DirectionLeft)
    @Test fun english() = checkNavigation(LayoutDirection.Ltr, Key.DirectionRight)

    private fun checkNavigation(direction: LayoutDirection, next: Key) {
        var exited = false
        val remote = object : InputModeManager {
            override val inputMode = InputMode.Keyboard
            override fun requestInputMode(inputMode: InputMode) = inputMode == InputMode.Keyboard
        }
        compose.setContent {
            CompositionLocalProvider(LocalInputModeManager provides remote, LocalLayoutDirection provides direction) {
                Row {
                    DialogButton("No", onClick = {}, initialFocus = true)
                    DialogButton("Yes", onClick = { exited = true }, style = DialogButtonStyle.Primary)
                }
            }
        }
        compose.onNodeWithText("No").assertIsFocused().performKeyInput { pressKey(next) }
        compose.onNodeWithText("Yes").assertIsFocused()
        compose.onNodeWithText("No").assertIsNotFocused()
        compose.runOnIdle { assertFalse(exited) }
    }
}
