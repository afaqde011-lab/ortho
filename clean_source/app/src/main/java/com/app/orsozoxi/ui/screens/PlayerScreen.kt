package com.app.orsozoxi.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Pause
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import com.app.orsozoxi.audio.SoundPlayer
import com.app.orsozoxi.ui.theme.Accent
import com.app.orsozoxi.ui.theme.PrimaryDark

/** Full-screen player for the audio files present in the APK. */
@Composable
fun PlayerScreen(asset: String, onClose: () -> Unit) {
    val context = LocalContext.current
    var playing by remember(asset) { mutableStateOf(true) }

    DisposableEffect(asset) {
        SoundPlayer.play(context, asset)
        onDispose { SoundPlayer.stop() }
    }

    Column(
        Modifier
            .fillMaxSize()
            .background(PrimaryDark)
            .padding(20.dp),
        verticalArrangement = Arrangement.SpaceBetween,
    ) {
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            IconButton(onClick = onClose) {
                Icon(Icons.Default.Close, contentDescription = "إغلاق", tint = Color.White)
            }
            Text(asset, color = Color.White)
        }

        Column(Modifier.fillMaxWidth(), horizontalAlignment = Alignment.CenterHorizontally) {
            Text("التشغيل", color = Color.White)
            Text(asset, color = Accent)
        }

        Row(
            Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.Center,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            IconButton(onClick = { SoundPlayer.stop(); playing = false }) {
                Icon(Icons.Default.Pause, contentDescription = "إيقاف", tint = Color.White)
            }
            Spacer(Modifier.padding(16.dp))
            IconButton(onClick = { SoundPlayer.play(context, asset); playing = true }) {
                Icon(Icons.Default.PlayArrow, contentDescription = "تشغيل", tint = Color.White)
            }
        }
    }
}
