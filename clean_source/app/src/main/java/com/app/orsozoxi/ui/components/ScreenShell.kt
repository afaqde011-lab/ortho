package com.app.orsozoxi.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.app.orsozoxi.ui.theme.Accent
import com.app.orsozoxi.ui.theme.Background

/** Shared visual shell: same canvas, title accent and spacing on every screen. */
@Composable
fun ScreenShell(
    title: String,
    content: @Composable ColumnScope.() -> Unit,
) {
    Box(Modifier.fillMaxSize().background(Background)) {
        Column(Modifier.fillMaxSize().padding(16.dp)) {
            Text(
                title,
                style = MaterialTheme.typography.headlineMedium,
                color = MaterialTheme.colorScheme.primary,
            )
            HorizontalDivider(
                Modifier.padding(vertical = 10.dp),
                color = Accent,
                thickness = 2.dp,
            )
            content()
        }
    }
}
