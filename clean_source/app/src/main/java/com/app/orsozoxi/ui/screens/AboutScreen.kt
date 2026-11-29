package com.app.orsozoxi.ui.screens

import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import com.app.orsozoxi.ui.components.ScreenShell

@Composable
fun AboutScreen() {
    ScreenShell("أسرة البرنامج") {
        Text("أرثوذكسى + القطمارس — الإصدار 13.10.0")
        Text("تم ارسال الرسالة من تطبيق أرثوذكسى+القطمارس")
    }
}
