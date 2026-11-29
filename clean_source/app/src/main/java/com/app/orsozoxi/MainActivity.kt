package com.app.orsozoxi

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import com.app.orsozoxi.ui.navigation.AppNavHost
import com.app.orsozoxi.ui.theme.OrsozoxiTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            OrsozoxiTheme { AppNavHost() }
        }
    }
}
