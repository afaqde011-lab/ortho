package com.app.orsozoxi.ui.screens

import androidx.compose.runtime.Composable
import com.app.orsozoxi.data.Reading
import com.app.orsozoxi.ui.components.ReadingList

@Composable
fun SanksarScreen() = ReadingList("سنكسار", listOf(Reading("سنكسار اليوم", "sanksar_day")))
