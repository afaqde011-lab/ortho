package com.app.orsozoxi.ui.screens

import androidx.compose.runtime.Composable
import com.app.orsozoxi.data.Reading
import com.app.orsozoxi.ui.components.ReadingList

@Composable
fun SagdaScreen() = ReadingList("صلوات السجدة", listOf(Reading("صلوات السجدة", "sagda_prays")))
