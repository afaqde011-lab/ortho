package com.app.orsozoxi.ui.screens

import androidx.compose.runtime.Composable
import com.app.orsozoxi.data.Reading
import com.app.orsozoxi.ui.components.ReadingList

@Composable
fun PsalmodyScreen() = ReadingList(
    "إبصلمودية",
    listOf(Reading("تسبحة يوم", "psalmody_day"), Reading("إبصلمودية", "psalmody")),
)
