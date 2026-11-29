package com.app.orsozoxi.ui.screens

import androidx.compose.runtime.Composable
import com.app.orsozoxi.data.LocalRepository
import com.app.orsozoxi.ui.components.ReadingList

@Composable
fun AgpyaScreen(onPlay: (String) -> Unit) = ReadingList("صلوات الأجبية", LocalRepository.agpya) { onPlay("music.mp3") }
