package com.app.orsozoxi.ui.theme

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

// Values copied verbatim from the APK's res/values/colors.xml
val Primary = Color(0xFF33479f)          // colorPrimary
val PrimaryDark = Color(0xFF131d72)      // colorPrimaryDark
val Accent = Color(0xFFee7429)           // colorAccent
val Background = Color(0xFFf5f5f5)       // colorBackground
val SurfaceLight = Color(0xFFf3f3f3)     // bg_color
val OnSurface = Color(0xFF000000)        // colorOnSurface
val WhiteBlue = Color(0xFF5cbee1)        // white_blue

private val LightColors = lightColorScheme(
    primary = Primary,
    onPrimary = Color.White,
    secondary = Accent,
    onSecondary = Color.White,
    background = Background,
    onBackground = OnSurface,
    surface = SurfaceLight,
    onSurface = OnSurface,
)

@Composable
fun OrsozoxiTheme(content: @Composable () -> Unit) {
    MaterialTheme(colorScheme = LightColors, content = content)
}
