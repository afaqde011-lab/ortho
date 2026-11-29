package com.app.orsozoxi.ui.screens

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Card
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.app.orsozoxi.data.LocalRepository
import com.app.orsozoxi.ui.components.ScreenShell

@Composable
fun MediaScreen(onPlay: (String) -> Unit) {
    ScreenShell("الصوت") {
        LazyColumn {
            items(LocalRepository.audioTracks) { a ->
                Card(
                    Modifier
                        .fillMaxWidth()
                        .padding(vertical = 4.dp)
                        .clickable { onPlay(a.asset) },
                ) { Text(a.label, Modifier.padding(14.dp)) }
            }
        }
    }
}
