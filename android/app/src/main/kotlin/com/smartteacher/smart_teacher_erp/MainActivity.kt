package com.smartteacher.smart_teacher_erp

import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                "teacher_erp_push",
                "إشعارات Smart Teacher ERP",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "تنبيهات الواجبات والمواد التعليمية وتحديثات التطبيق"
                enableVibration(true)
            }
            getSystemService(NotificationManager::class.java).createNotificationChannel(channel)
        }
    }
}
