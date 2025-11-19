// Notification types
export type NotificationType =
  | 'task_reminder'
  | 'task_overdue'
  | 'achievement'
  | 'low_stock'
  | 'daily_summary'

export interface NotificationPreferences {
  id: string
  user_id: string
  enabled: boolean
  reminder_time: number // minutes before task
  daily_summary: boolean
  low_stock: boolean
  achievement_unlocks: boolean
  browser_notifications: boolean
  created_at: string
  updated_at: string
}

export interface Notification {
  id: string
  user_id: string
  type: NotificationType
  title: string
  message: string
  data?: Record<string, any>
  read: boolean
  created_at: string
}

export interface NotificationPreferencesFormData {
  enabled: boolean
  reminder_time: number
  daily_summary: boolean
  low_stock: boolean
  achievement_unlocks: boolean
  browser_notifications: boolean
}
