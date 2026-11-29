package com.app.orsozoxi.ui.screens

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Card
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.app.orsozoxi.audio.SoundPlayer
import com.app.orsozoxi.data.LocalRepository
import com.app.orsozoxi.ui.components.ScreenShell

@Composable
fun HomeScreen(onOpen: (String) -> Unit, onPlay: (String) -> Unit) {
    DisposableEffect(Unit) { onDispose { SoundPlayer.stop() } }
    ScreenShell("أرثوذكسى + القطمارس") {
        LazyColumn {
            items(LocalRepository.features) { f ->
                Card(
                    Modifier
                        .fillMaxWidth()
                        .padding(vertical = 4.dp)
                        .clickable { onOpen(f.id) },
                ) {
                    androidx.compose.foundation.layout.Column(Modifier.padding(14.dp)) {
                        Text(f.title, style = MaterialTheme.typography.titleMedium)
                        Text(f.subtitle, style = MaterialTheme.typography.bodySmall)
                    }
                }
            }
            item {
                Text(
                    "أسرة البرنامج",
                    style = MaterialTheme.typography.titleSmall,
                    modifier = Modifier.padding(top = 14.dp),
                )
            }
            items(LocalRepository.audioTracks) { a ->
                Card(
                    Modifier
                        .fillMaxWidth()
                        .padding(vertical = 4.dp)
                        .clickable { onPlay(a.asset) },
                ) {
                    Text(a.label, Modifier.padding(14.dp))
                }
            }
        }
    }
}
