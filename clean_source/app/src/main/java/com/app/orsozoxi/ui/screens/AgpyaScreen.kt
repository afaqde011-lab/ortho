package com.app.orsozoxi.ui.screens

import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ArrowBack
import androidx.compose.material.icons.filled.ArrowForward
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material3.Button
import androidx.compose.material3.DropdownMenu
import androidx.compose.material3.DropdownMenuItem
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.app.orsozoxi.data.LocalRepository
import com.app.orsozoxi.ui.components.ScreenShell

/**
 * Matches the original AgpyaActivity: two spinners (prayer + part) and
 * previous/next buttons that move between the parts of the chosen prayer.
 */
@Composable
fun AgpyaScreen(onPlay: (String) -> Unit) {
    var prayer by remember { mutableIntStateOf(0) }
    var part by remember { mutableIntStateOf(0) }
    var prayerExpanded by remember { mutableStateOf(false) }
    var partExpanded by remember { mutableStateOf(false) }
    val parts = LocalRepository.agpyaParts(prayer)
    if (part >= parts.size) part = 0

    ScreenShell("صلوات الأجبية") {
        MenuPicker(
            label = LocalRepository.agpyaPrayers[prayer],
            expanded = prayerExpanded,
            onExpand = { prayerExpanded = it },
            items = LocalRepository.agpyaPrayers,
            onSelect = { index -> prayer = index; part = 0 },
        )

        Text(
            "اختر جزء الصلاة",
            style = MaterialTheme.typography.titleSmall,
            modifier = Modifier.padding(top = 12.dp),
        )
        MenuPicker(
            label = parts[part],
            expanded = partExpanded,
            onExpand = { partExpanded = it },
            items = parts,
            onSelect = { index -> part = index },
        )

        Row(
            Modifier.fillMaxWidth().padding(top = 14.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            IconButton(onClick = { if (part > 0) part-- }) {
                Icon(Icons.Default.ArrowBack, contentDescription = "السابق")
            }
            Button(
                onClick = { onPlay("music.mp3") },
                modifier = Modifier.weight(1f),
            ) {
                Icon(Icons.Default.PlayArrow, contentDescription = "تشغيل")
                Text(" ${LocalRepository.agpyaPrayers[prayer]} — ${parts[part]}")
            }
            IconButton(onClick = { if (part < parts.lastIndex) part++ }) {
                Icon(Icons.Default.ArrowForward, contentDescription = "التالي")
            }
        }
    }
}

@Composable
private fun MenuPicker(
    label: String,
    expanded: Boolean,
    onExpand: (Boolean) -> Unit,
    items: List<String>,
    onSelect: (Int) -> Unit,
) {
    androidx.compose.foundation.layout.Box {
        Button(
            onClick = { onExpand(true) },
            modifier = Modifier.fillMaxWidth(),
        ) { Text(label) }
        DropdownMenu(
            expanded = expanded,
            onDismissRequest = { onExpand(false) },
        ) {
            items.forEachIndexed { index, text ->
                DropdownMenuItem(
                    text = { Text(text) },
                    onClick = { onSelect(index); onExpand(false) },
                )
            }
        }
    }
}
