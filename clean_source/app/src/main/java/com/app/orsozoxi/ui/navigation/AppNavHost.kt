package com.app.orsozoxi.ui.navigation

import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Book
import androidx.compose.material.icons.filled.Home
import androidx.compose.material.icons.filled.LibraryMusic
import androidx.compose.material.icons.filled.MoreHoriz
import androidx.compose.material.icons.filled.Schedule
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import com.app.orsozoxi.ui.screens.AboutScreen
import com.app.orsozoxi.ui.screens.AgpyaScreen
import com.app.orsozoxi.ui.screens.BibleScreen
import com.app.orsozoxi.ui.screens.HomeScreen
import com.app.orsozoxi.ui.screens.KatamarsScreen
import com.app.orsozoxi.ui.screens.MediaScreen
import com.app.orsozoxi.ui.screens.PlayerScreen
import com.app.orsozoxi.ui.screens.PsalmodyScreen
import com.app.orsozoxi.ui.screens.SaintsScreen
import com.app.orsozoxi.ui.screens.SagdaScreen
import com.app.orsozoxi.ui.screens.SanksarScreen

private val tabs = listOf(
    "الرئيسية" to Icons.Default.Home,
    "الكتاب المقدس" to Icons.Default.Book,
    "الأجبية" to Icons.Default.Schedule,
    "القطمارس" to Icons.Default.LibraryMusic,
    "المزيد" to Icons.Default.MoreHoriz,
)

@Composable
fun AppNavHost() {
    var selected by remember { mutableIntStateOf(0) }
    var detail by remember { mutableStateOf<String?>(null) }
    var playing by remember { mutableStateOf<String?>(null) }

    Scaffold(
        bottomBar = {
            NavigationBar {
                tabs.forEachIndexed { index, (label, icon) ->
                    NavigationBarItem(
                        selected = selected == index && detail == null,
                        onClick = { selected = index; detail = null },
                        icon = { Icon(icon, contentDescription = label) },
                        label = { Text(label) },
                    )
                }
            }
        }
    ) { padding ->
        androidx.compose.foundation.layout.Box(Modifier.padding(padding)) {
            val open = { id: String -> detail = id }
            when {
                detail == "agpya" -> AgpyaScreen(onPlay = { playing = it })
                detail == "psalmody" -> PsalmodyScreen()
                detail == "sagda" -> SagdaScreen()
                detail == "sanksar" -> SanksarScreen()
                detail == "saints" -> SaintsScreen()
                detail == "media" -> MediaScreen(onPlay = { playing = it })
                detail == "about" -> AboutScreen()
                selected == 0 -> HomeScreen(onOpen = open, onPlay = { playing = it })
                selected == 1 -> BibleScreen()
                selected == 2 -> AgpyaScreen(onPlay = { playing = it })
                selected == 3 -> KatamarsScreen()
                else -> HomeScreen(onOpen = open, onPlay = { playing = it })
            }
            playing?.let { PlayerScreen(asset = it, onClose = { playing = null }) }
        }
    }
}
