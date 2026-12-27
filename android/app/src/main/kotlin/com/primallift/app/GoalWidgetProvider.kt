package com.primallift.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import java.time.LocalDate
import java.time.temporal.ChronoUnit

/**
 * Home-screen widget: weekly goal and streak. The app writes the texts
 * (GoalWidgetContent in Dart, same keys) for this week, next week and any
 * later week; the widget picks one from the stored Monday, so it stays right
 * when the app is not opened for a while.
 */
class GoalWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val texts = texts(context, widgetData, LocalDate.now())
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.goal_widget).apply {
                setTextViewText(R.id.goal_widget_title, texts.title)
                setTextViewText(R.id.goal_widget_progress, texts.progress)
                setTextViewText(R.id.goal_widget_streak, texts.streak)
                setViewVisibility(
                    R.id.goal_widget_streak,
                    if (texts.streak.isEmpty()) View.GONE else View.VISIBLE,
                )
                setOnClickPendingIntent(
                    R.id.goal_widget_root,
                    HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
                )
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }

    private data class Texts(val title: String, val progress: String, val streak: String)

    private fun texts(context: Context, data: SharedPreferences, today: LocalDate): Texts {
        val start = data.getString("goal_week_start", null)
            ?.let { runCatching { LocalDate.parse(it) }.getOrNull() }
        val title = data.getString("goal_title", null)
        if (start == null || title == null) {
            return Texts(context.getString(R.string.goal_widget_label), context.getString(R.string.goal_widget_empty), "")
        }
        val weeks = Math.floorDiv(ChronoUnit.DAYS.between(start, today), 7L)
        fun get(key: String) = data.getString(key, null) ?: ""
        return when {
            weeks <= 0L -> Texts(title, get("goal_progress_now"), get("goal_streak_now"))
            weeks == 1L -> Texts(title, get("goal_progress_next"), get("goal_streak_next"))
            else -> Texts(title, get("goal_progress_later"), "")
        }
    }
}
