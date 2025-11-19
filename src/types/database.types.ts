// Database types for Supabase
export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export interface Database {
  public: {
    Tables: {
      family_members: {
        Row: {
          id: string
          name: string
          avatar_url: string | null
          color: string
          age_category: 'Adult' | 'Teen' | 'Child'
          notification_sound: string
          points: number
          streak: number
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          name: string
          avatar_url?: string | null
          color: string
          age_category: 'Adult' | 'Teen' | 'Child'
          notification_sound?: string
          points?: number
          streak?: number
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          name?: string
          avatar_url?: string | null
          color?: string
          age_category?: 'Adult' | 'Teen' | 'Child'
          notification_sound?: string
          points?: number
          streak?: number
          created_at?: string
          updated_at?: string
        }
      }
      tasks: {
        Row: {
          id: string
          title: string
          room: string
          task_type: string
          assigned_to: string
          priority: 'High' | 'Medium' | 'Low'
          estimated_duration: number
          notes: string | null
          recurrence_rule: string | null
          start_date: string
          end_date: string | null
          skip_dates: string[]
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          title: string
          room: string
          task_type: string
          assigned_to: string
          priority: 'High' | 'Medium' | 'Low'
          estimated_duration: number
          notes?: string | null
          recurrence_rule?: string | null
          start_date: string
          end_date?: string | null
          skip_dates?: string[]
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          title?: string
          room?: string
          task_type?: string
          assigned_to?: string
          priority?: 'High' | 'Medium' | 'Low'
          estimated_duration?: number
          notes?: string | null
          recurrence_rule?: string | null
          start_date?: string
          end_date?: string | null
          skip_dates?: string[]
          created_at?: string
          updated_at?: string
        }
      }
      task_supplies: {
        Row: {
          id: string
          task_id: string
          supply_id: string
          created_at: string
        }
        Insert: {
          id?: string
          task_id: string
          supply_id: string
          created_at?: string
        }
        Update: {
          id?: string
          task_id?: string
          supply_id?: string
          created_at?: string
        }
      }
      task_completions: {
        Row: {
          id: string
          task_id: string
          completed_by: string
          completed_at: string
          time_taken: number | null
          on_time: boolean
          notes: string | null
          created_at: string
        }
        Insert: {
          id?: string
          task_id: string
          completed_by: string
          completed_at: string
          time_taken?: number | null
          on_time: boolean
          notes?: string | null
          created_at?: string
        }
        Update: {
          id?: string
          task_id?: string
          completed_by?: string
          completed_at?: string
          time_taken?: number | null
          on_time?: boolean
          notes?: string | null
          created_at?: string
        }
      }
      supplies: {
        Row: {
          id: string
          name: string
          category: string
          quantity: number
          min_quantity: number
          cost: number | null
          purchase_link: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          name: string
          category: string
          quantity: number
          min_quantity: number
          cost?: number | null
          purchase_link?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          name?: string
          category?: string
          quantity?: number
          min_quantity?: number
          cost?: number | null
          purchase_link?: string | null
          created_at?: string
          updated_at?: string
        }
      }
      notifications: {
        Row: {
          id: string
          user_id: string
          type: string
          title: string
          message: string
          data: Json | null
          read: boolean
          created_at: string
        }
        Insert: {
          id?: string
          user_id: string
          type: string
          title: string
          message: string
          data?: Json | null
          read?: boolean
          created_at?: string
        }
        Update: {
          id?: string
          user_id?: string
          type?: string
          title?: string
          message?: string
          data?: Json | null
          read?: boolean
          created_at?: string
        }
      }
      notification_preferences: {
        Row: {
          id: string
          user_id: string
          enabled: boolean
          reminder_time: number
          daily_summary: boolean
          low_stock: boolean
          achievement_unlocks: boolean
          browser_notifications: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          user_id: string
          enabled?: boolean
          reminder_time?: number
          daily_summary?: boolean
          low_stock?: boolean
          achievement_unlocks?: boolean
          browser_notifications?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          user_id?: string
          enabled?: boolean
          reminder_time?: number
          daily_summary?: boolean
          low_stock?: boolean
          achievement_unlocks?: boolean
          browser_notifications?: boolean
          created_at?: string
          updated_at?: string
        }
      }
      achievements: {
        Row: {
          id: string
          name: string
          display_name: string
          description: string
          icon: string
          category: string
          points: number
          tier: string
          unlock_criteria: Json
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          display_name: string
          description: string
          icon: string
          category: string
          points?: number
          tier?: string
          unlock_criteria: Json
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          display_name?: string
          description?: string
          icon?: string
          category?: string
          points?: number
          tier?: string
          unlock_criteria?: Json
          created_at?: string
        }
      }
      user_achievements: {
        Row: {
          id: string
          user_id: string
          achievement_id: string
          unlocked_at: string
          progress: number
        }
        Insert: {
          id?: string
          user_id: string
          achievement_id: string
          unlocked_at?: string
          progress?: number
        }
        Update: {
          id?: string
          user_id?: string
          achievement_id?: string
          unlocked_at?: string
          progress?: number
        }
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      check_and_award_achievement: {
        Args: { p_user_id: string }
        Returns: undefined
      }
      get_achievement_progress: {
        Args: { p_user_id: string; p_achievement_name: string }
        Returns: undefined
      }
    }
    Enums: {
      [_ in never]: never
    }
  }
}
