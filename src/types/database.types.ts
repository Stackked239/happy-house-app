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
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      [_ in never]: never
    }
  }
}
